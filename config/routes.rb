post 'projects/:id/download', to: 'download#edit'
get  'issues/:id/download_attachments', to: 'download#issue_attachments', as: :download_issue_attachments
