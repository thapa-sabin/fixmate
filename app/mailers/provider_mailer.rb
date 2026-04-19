class ProviderMailer < ApplicationMailer
  def approval_email(service_provider)
    @service_provider = service_provider
    @user = service_provider.user

    mail(
    to: @user.email,
    subject: "Your Service Provider Profile has been Approved. Thank you for your interest. Welcome to FixMate, we look forward to working with you.",
    )
  end
end
