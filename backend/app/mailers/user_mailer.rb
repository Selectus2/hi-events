# frozen_string_literal: true

class UserMailer < ApplicationMailer
  def invitation(user:, account:, inviter:, role:)
    @user    = user
    @account = account
    @inviter = inviter
    @role    = role
    mail(to: user.email, subject: "You've been invited to #{account.name}")
  end

  def export_ready(user:, blob_url:)
    @user     = user
    @blob_url = blob_url
    mail(to: user.email, subject: "Your export is ready")
  end
end
