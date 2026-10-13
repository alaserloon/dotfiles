{ inputs, ... }:

{
  imports = [
    inputs.umbriel.homeModules.default
  ];

  programs.umbriel = {
    enable = true;
    settings = builtins.fromTOML (builtins.readFile ./configuration.toml);
  };

  xdg.configFile = {
    "umbriel/outputs.toml" = { source = ./outputs.toml; force = true; };
    "umbriel/inputs.toml" = { source = ./inputs.toml; force = true; };
    "umbriel/keybinds.toml" = { source = ./keybinds.toml; force = true; };
    "umbriel/layout.toml" = { source = ./layout.toml; force = true; };
    "umbriel/appearance.toml" = { source = ./appearance.toml; force = true; };
    "umbriel/window-rules.toml" = { source = ./window-rules.toml; force = true; };
    "umbriel/animations.toml" = { source = ./animations.toml; force = true; };
    "umbriel/shaders/beam/effect.toml" = { source = ./shaders/beam/effect.toml; force = true; };
    "umbriel/shaders/beam/beam.glsl" = { source = ./shaders/beam/beam.glsl; force = true; };
    "umbriel/shaders/heartbeat/effect.toml" = { source = ./shaders/heartbeat/effect.toml; force = true; };
    "umbriel/shaders/heartbeat/heartbeat.glsl" = { source = ./shaders/heartbeat/heartbeat.glsl; force = true; };
    "umbriel/shaders/blood-in/blood-in.glsl" = { source = ./shaders/blood-in/blood-in.glsl; force = true; };
    "umbriel/shaders/blood-in/effect.toml" = { source = ./shaders/blood-in/effect.toml; force = true; };
    "umbriel/shaders/blood-out/blood-out.glsl" = { source = ./shaders/blood-out/blood-out.glsl; force = true; };
    "umbriel/shaders/blood-out/effect.toml" = { source = ./shaders/blood-out/effect.toml; force = true; };
    "umbriel/shaders/vampire-wake/effect.toml" = { source = ./shaders/vampire-wake/effect.toml; force = true; };
    "umbriel/shaders/vampire-wake/shader.glsl" = { source = ./shaders/vampire-wake/shader.glsl; force = true; };
  };
}
