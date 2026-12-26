require File.expand_path('../../test_helper', __FILE__)

class DownloadControllerTest < Redmine::ControllerTest
  fixtures :projects, :users, :roles, :members, :member_roles, :issues, :issue_statuses, :trackers, :enumerations, :attachments

  def test_issue_attachments_returns_404_when_disabled
    @request.session[:user_id] = 1
    with_settings(plugin_download_button: { 'enable_issue_zip' => '0' }) do
      get :issue_attachments, params: { id: 1 }
      assert_response 404
    end
  end

  def test_issue_attachments_returns_403_when_issue_not_visible
    @request.session[:user_id] = nil
    issue = Issue.find(4) # private project issue
    with_settings(plugin_download_button: { 'enable_issue_zip' => '1' }) do
      get :issue_attachments, params: { id: issue.id }
      assert_response 403
    end
  end

  def test_issue_attachments_returns_404_when_issue_missing
    @request.session[:user_id] = 1
    with_settings(plugin_download_button: { 'enable_issue_zip' => '1' }) do
      get :issue_attachments, params: { id: 999_999 }
      assert_response 404
    end
  end
end
