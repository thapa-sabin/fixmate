RailsAdmin.config do |config|
  config.asset_source = :importmap

  # Devise authentication setup
  config.authenticate_with do
    warden.authenticate! scope: :user
  end
  config.current_user_method(&:current_user)

  # ✅ Restrict RailsAdmin to only admin users
  config.authorize_with do
    unless current_user&.admin?
      redirect_to main_app.root_path, alert: "Access denied."
    end
  end

  # User model configuration
  config.model "User" do
    list do
      fields :id, :email, :role, :created_at

      field :confirmed_at do
        visible false
      end

      configure :role do
        filterable true
        searchable false
      end

      configure :created_at do
        filterable true
      end
    end

    edit do
      group :authentication do
        label "Login Credentials"
        field :email
        field :password
        field :password_confirmation
      end

      group :profile do
        label "User Profile"
        field :role
      end

      group :devise_status do
        label "Security Status"
        field :remember_created_at do
          read_only true
        end
        field :reset_password_sent_at do
          read_only true
        end
      end
    end

    show do
      group :basic_info do
        label "Basic Information"
        field :id
        field :email
        field :role
        field :created_at
      end

      group :security_timestamps do
        label "Security Timestamps"
        field :remember_created_at
        field :reset_password_sent_at
        field :current_sign_in_at
        field :last_sign_in_at
      end
    end
  end

  # ServiceProvider model configuration
  config.model 'ServiceProvider' do
    list do
      field :id
      field :user
      field :category
      field :approved
    end

    edit do
      field :approved
      field :category
    end
  end
  # RailsAdmin actions
  config.actions do
    dashboard
    index
    new
    export
    bulk_delete
    show
    edit
    delete
    show_in_app
  end
end
