{
  pkgs,
  ...
}:

{
  home.sessionVariables = {
    ZELLIJ_AUTO_ATTACH = true;
    ZELLIJ_AUTO_EXIT = true;
  };

  programs.zellij = {
    enable = true;
    plugins = with pkgs.zellijPlugins; [
      zjstatus
    ];

    settings = {
      theme = "ansi";
      show_startup_tips = false;
      copy_on_select = false;
      focus_follows_mouse = true;
      scroll_mode_sync = false;

      keybinds.normal._children = [
        {
          bind = {
            _args = [ "Ctrl Shift c" ];
            Copy = { };
          };
        }
      ];
    };

    layouts = {
      default = {
        layout = {
          _children = [
            {
              default_tab_template = {
                _children = [
                  {
                    pane = {
                      _props = {
                        size = 1;
                        borderless = true;
                      };
                      plugin = {
                        _props = {
                          location = "zjstatus";
                        };
                        _children = [
                          {
                            format_left = "{mode}#[bg=#181926] {tabs}";
                            format_center = "";

                            format_right = "{swap_layout} #[bg=#181926,fg=##777777] {command_username}@{command_hostname}: {session}";
                            format_space = "#[bg=#181926]";
                            format_hide_on_overlength = false;
                            format_precedence = "crl";

                            border_enabled = true;
                            border_char = "─";
                            border_format = "#[fg=#6C7086]{char}";
                            border_position = "top";

                            # hide_frame_for_single_pane = true; # TODO https://github.com/dj95/zjstatus/issues/174

                            mode_normal = "#[bg=#a6da95,fg=#181926,bold] NORMAL#[bg=#181926,fg=#a6da95]";
                            mode_locked = "#[bg=#6e738d,fg=#181926,bold] LOCKED  #[bg=#181926,fg=#6e738d]";
                            mode_resize = "#[bg=#8aadf4,fg=#181926,bold] RESIZE#[bg=#181926,fg=#8aadf4]";
                            mode_pane = "#[bg=#8aadf4,fg=#181926,bold] PANE#[bg=#181926,fg=#8aadf4]";
                            mode_tab = "#[bg=#8aadf4,fg=#181926,bold] TAB#[bg=#181926,fg=#8aadf4]";
                            mode_scroll = "#[bg=#8aadf4,fg=#181926,bold] SCROLL#[bg=#181926,fg=#8aadf4]";
                            mode_enter_search = "#[bg=#8aadf4,fg=#181926,bold] ENT-SEARCH#[bg=#181926,fg=#8aadf4]";
                            mode_search = "#[bg=#8aadf4,fg=#181926,bold] SEARCHARCH#[bg=#181926,fg=#8aadf4]";
                            mode_rename_tab = "#[bg=#8aadf4,fg=#181926,bold] RENAME-TAB#[bg=#181926,fg=#8aadf4]";
                            mode_rename_pane = "#[bg=#8aadf4,fg=#181926,bold] RENAME-PANE#[bg=#181926,fg=#8aadf4]";
                            mode_session = "#[bg=#8aadf4,fg=#181926,bold] SESSION#[bg=#181926,fg=#8aadf4]";
                            mode_move = "#[bg=#8aadf4,fg=#181926,bold] MOVE#[bg=#181926,fg=#8aadf4]";
                            mode_prompt = "#[bg=#8aadf4,fg=#181926,bold] PROMPT#[bg=#181926,fg=#8aadf4]";
                            mode_tmux = "#[bg=#f5a97f,fg=#181926,bold] TMUX#[bg=#181926,fg=#f5a97f]";

                            # formatting for inactive tabs
                            tab_normal = "#[bg=#181926,fg=#8bd5ca]#[bg=#8bd5ca,fg=#1e2030,bold]{index} #[bg=#363a4f,fg=#8bd5ca,bold] {name}{floating_indicator}#[bg=#181926,fg=#363a4f,bold]";
                            tab_normal_fullscreen = "#[bg=#181926,fg=#8bd5ca]#[bg=#8bd5ca,fg=#1e2030,bold]{index} #[bg=#363a4f,fg=#8bd5ca,bold] {name}{fullscreen_indicator}#[bg=#181926,fg=#363a4f,bold]";
                            tab_normal_sync = "#[bg=#181926,fg=#8bd5ca]#[bg=#8bd5ca,fg=#1e2030,bold]{index} #[bg=#363a4f,fg=#8bd5ca,bold] {name}{sync_indicator}#[bg=#181926,fg=#363a4f,bold]";

                            # formatting for the current active tab
                            tab_active = "#[bg=#181926,fg=#eed49f]#[bg=#eed49f,fg=#1e2030,bold]{index} #[bg=#363a4f,fg=#eed49f,bold] {name}{floating_indicator}#[bg=#181926,fg=#363a4f,bold]";
                            tab_active_fullscreen = "#[bg=#181926,fg=#eed49f]#[bg=#eed49f,fg=#1e2030,bold]{index} #[bg=#363a4f,fg=#eed49f,bold] {name}{fullscreen_indicator}#[bg=#181926,fg=#363a4f,bold]";
                            tab_active_sync = "#[bg=#181926,fg=#eed49f]#[bg=#eed49f,fg=#1e2030,bold]{index} #[bg=#363a4f,fg=#eed49f,bold] {name}{sync_indicator}#[bg=#181926,fg=#363a4f,bold]";

                            # separator between the tabs
                            tab_separator = "#[bg=#181926] ";

                            # indicators
                            tab_sync_indicator = "  ";
                            tab_fullscreen_indicator = " 󰊓";
                            tab_floating_indicator = " 󰹙 ";

                            command_hostname_command = "hostname";
                            command_hostname_format = "{stdout}";
                            command_hostname_interval = "0";
                            command_hostname_rendermode = "static";

                            command_username_command = "id -un";
                            command_username_format = "{stdout}";
                            command_username_interval = "0";
                            command_username_rendermode = "static";
                          }
                        ];
                      };
                    };
                  }
                  {
                    children = { };
                  }
                  {
                    pane = {
                      borderless = true;
                      plugin = {
                        location = "zellij:status-bar";
                      };
                      size = 1;
                    };
                  }
                ];
              };
            }
          ];
        };
      };
    };

    # themes = {
    #   custom = {
    #     text_unselected = {
    #       base = 15;
    #       background = 0;
    #       emphasis_0 = 9;
    #       emphasis_1 = 6;
    #       emphasis_2 = 2;
    #       emphasis_3 = 5;
    #     };
    #     text_selected = {
    #       base = 15;
    #       background = 8;
    #       emphasis_0 = 9;
    #       emphasis_1 = 6;
    #       emphasis_2 = 2;
    #       emphasis_3 = 5;
    #     };
    #     ribbon_selected = {
    #       base = 0;
    #       background = 2;
    #       emphasis_0 = 1;
    #       emphasis_1 = 9;
    #       emphasis_2 = 5;
    #       emphasis_3 = 4;
    #     };
    #     ribbon_unselected = {
    #       base = 0;
    #       background = 7;
    #       emphasis_0 = 1;
    #       emphasis_1 = 15;
    #       emphasis_2 = 4;
    #       emphasis_3 = 5;
    #     };
    #     ribbon_hover = {
    #       base = 0;
    #       background = 15;
    #       emphasis_0 = 1;
    #       emphasis_1 = 8;
    #       emphasis_2 = 4;
    #       emphasis_3 = 5;
    #     };
    #     table_title = {
    #       base = 2;
    #       background = 0;
    #       emphasis_0 = 9;
    #       emphasis_1 = 6;
    #       emphasis_2 = 2;
    #       emphasis_3 = 5;
    #     };
    #     table_cell_selected = {
    #       base = 15;
    #       background = 8;
    #       emphasis_0 = 9;
    #       emphasis_1 = 6;
    #       emphasis_2 = 2;
    #       emphasis_3 = 5;
    #     };
    #     table_cell_unselected = {
    #       base = 15;
    #       background = 0;
    #       emphasis_0 = 9;
    #       emphasis_1 = 6;
    #       emphasis_2 = 2;
    #       emphasis_3 = 5;
    #     };
    #     list_selected = {
    #       base = 15;
    #       background = 8;
    #       emphasis_0 = 9;
    #       emphasis_1 = 6;
    #       emphasis_2 = 2;
    #       emphasis_3 = 5;
    #     };
    #     list_unselected = {
    #       base = 15;
    #       background = 0;
    #       emphasis_0 = 9;
    #       emphasis_1 = 6;
    #       emphasis_2 = 2;
    #       emphasis_3 = 5;
    #     };
    #     frame_selected = {
    #       base = 2;
    #       background = 0;
    #       emphasis_0 = 9;
    #       emphasis_1 = 6;
    #       emphasis_2 = 5;
    #       emphasis_3 = 0;
    #     };
    #     frame_highlight = {
    #       base = 9;
    #       background = 0;
    #       emphasis_0 = 5;
    #       emphasis_1 = 9;
    #       emphasis_2 = 9;
    #       emphasis_3 = 9;
    #     };
    #     exit_code_success = {
    #       base = 2;
    #       background = 0;
    #       emphasis_0 = 6;
    #       emphasis_1 = 0;
    #       emphasis_2 = 5;
    #       emphasis_3 = 4;
    #     };
    #     exit_code_error = {
    #       base = 1;
    #       background = 0;
    #       emphasis_0 = 3;
    #       emphasis_1 = 0;
    #       emphasis_2 = 0;
    #       emphasis_3 = 0;
    #     };
    #     multiplayer_user_colors = {
    #       player_1 = 5;
    #       player_2 = 4;
    #       player_3 = 0;
    #       player_4 = 3;
    #       player_5 = 6;
    #       player_6 = 0;
    #       player_7 = 1;
    #       player_8 = 0;
    #       player_9 = 0;
    #       player_10 = 0;
    #     };
    #   };
    # };
  };
}
