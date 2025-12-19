class SessionsController < ApplicationController
  # GET /login
  def new
    # Renders the login form
  end

  # POST /login
  def create
    user = User.find_by(email: params[:email])
    
    if user && user.authenticate(params[:password])
      # Log the user in
      session[:user_id] = user.id
      redirect_to root_path, notice: "Logged in successfully!"
    else
      flash.now[:alert] = "Invalid email or password"
      render :new, status: :unprocessable_entity
    end
  end

  # DELETE /logout
  def destroy
    session[:user_id] = nil
    redirect_to login_path, notice: "Logged out successfully!"
  end
end