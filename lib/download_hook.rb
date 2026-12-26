require_relative '../app/helpers/download_helper'

class DownloadHook < Redmine::Hook::ViewListener
    include Redmine::I18n
    include DownloadHelper

    def view_layouts_base_html_head(context = {})
        styles = stylesheet_link_tag('download', plugin: 'download_button')
        if File.exist?(File.join(__dir__, "../assets/stylesheets/#{Setting.ui_theme}.css"))
            styles << stylesheet_link_tag(Setting.ui_theme, plugin: 'download_button')
        end
        if File.exist?(File.join(__dir__, '../assets/stylesheets/custom.css'))
            styles << stylesheet_link_tag('custom', plugin: 'download_button')
        end
        styles
    end

    render_on :view_layouts_base_content, partial: 'download/warning'
    render_on :view_layouts_base_sidebar, partial: 'download/sidebar'
    render_on :view_issues_show_details_bottom, partial: 'download/issue_zip'

    # render_on :view_projects_roadmap_version_bottom, partial: 'download/version'

end
