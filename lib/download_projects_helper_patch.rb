module DownloadProjectsHelperPatch
    def project_settings_tabs
        tabs = super
        settings = Setting.respond_to?(:plugin_download_button) && Setting.plugin_download_button.is_a?(Hash) ? Setting.plugin_download_button : {}
        return tabs if settings['disable_project_settings'].to_s == '1'

        if User.current.allowed_to?(:manage_download_button, @project)
            tabs.push({ name:    'download',
                        action:  :manage_download_button,
                        partial: 'projects/settings/download',
                        label:   :locale_download })
        end
        tabs
    end
end
