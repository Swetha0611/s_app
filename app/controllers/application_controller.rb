class ApplicationController < ActionController::Base
  def after_sign_in_path_for(resource)
    flash[:notice] = "Registration is completed"
    root_path
  end

protected

def after_sign_out_path_for(resource_or_scope)
  new_user_session_path # This is the login page
 end
end