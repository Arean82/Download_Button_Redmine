module DownloadProjectsHelperPatch
    def project_settings_tabs
        tabs = super
        if User.current.allowed_to?(:manage_download_button, @project)
            tabs.push({ name:    'download',
                        action:  :manage_download_button,
                        partial: 'projects/settings/download',
                        label:   :locale_download })
        end
        tabs
    end
end
