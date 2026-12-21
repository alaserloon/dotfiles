{ config, lib, pkgs, ... }:

let
  # GGUF files live outside the nix store; place them here manually.
  modelDir = "/var/lib/llama-cpp/models";

  # CUDA build of llama.cpp. First build compiles from source (slow) unless
  # you add the CUDA binary caches. Use rocmSupport / vulkanSupport instead
  # if you are not on NVIDIA.
  llamaServer = lib.getExe' (pkgs.llama-cpp.override { cudaSupport = true; }) "llama-server";

  # ---- Model ---------------------------------------------------------------
  modelFile = "Qwen4-35B-A3B-Uncensored-APEX-I-Nano.gguf";
  mmprojFile = "mmproj-Qwen4-35B-A3B-Uncensored-BF16.gguf";

  # Context length. KV cache is q8_0; drop to 32768 first if VRAM runs short.
  ctx = 131072;

  # MoE offload: expert weights of the first N layers stay in system RAM,
  # everything else runs on the GPU. Starting guess for a 24 GiB RTX 4090
  # (Nano is ~22 GiB, so it nearly fits entirely). Tune it from
  # `journalctl -u llama-swap` on a cold load:
  #   cudaMalloc OOM          -> raise by 2
  #   loads with >2 GiB spare -> lower by 2 (0 = everything on the GPU)
  nCpuMoe = 0;

  # Set to true after downloading the mmproj file into modelDir.
  vision = false;

  serverArgs = [
    "-c"
    (toString ctx)
    "-ngl"
    "99"
    "--n-cpu-moe"
    (toString nCpuMoe)
    "--cache-type-k"
    "q8_0"
    "--cache-type-v"
    "q8_0"
    "-fa"
    "on"
    "--no-webui"
    # use the chat template embedded in the GGUF (needed for tool calls)
    "--jinja"
    # reuse KV blocks across repeated multi-turn prefixes
    "--cache-reuse"
    "256"
    # Ryzen 7 9800X3D: 8 physical cores for decode, 16 threads for prefill
    "-t"
    "8"
    "--threads-batch"
    "16"
  ] ++ lib.optionals vision [
    "--mmproj"
    "${modelDir}/${mmprojFile}"
  ];
in
{
  services.llama-swap = {
    enable = true;

    # Local only. Change to "0.0.0.0" and set openFirewall = true to expose it.
    listenAddress = "127.0.0.1";
    port = 8080;
    openFirewall = false;

    settings = {
      # Cold-loading ~22 GiB of weights can exceed the 120s default.
      healthCheckTimeout = 600;

      models."qwen4-apex-nano" = {
        # "\${PORT}" is a llama-swap runtime macro; escaped so Nix leaves it literal.
        cmd = lib.concatStringsSep " " ([
          llamaServer
          "--model"
          "${modelDir}/${modelFile}"
          "--port"
          "\${PORT}"
        ] ++ serverArgs);

        # Unload after an hour idle.
        ttl = 3600;
      };
    };
  };

  # World-readable so the llama-swap DynamicUser can read the models.
  systemd.tmpfiles.rules = [
    "d ${modelDir} 0755 root root -"
  ];
}
