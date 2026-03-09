defmodule Statecraft.Accounts.User.Senders.SendPasswordResetEmail do
  @moduledoc """
  Sends a password reset email
  """

  use AshAuthentication.Sender
  use StatecraftWeb, :verified_routes

  import Swoosh.Email

  alias Statecraft.Mailer

  @impl true
  def send(user, token, _) do
    from_name = Application.get_env(:statecraft, :system_email)[:from_name]
    from_email = Application.get_env(:statecraft, :system_email)[:from_email]

    new()
    |> from({from_name, from_email})
    |> to(to_string(user.email))
    |> subject("Reset your password")
    |> html_body(body(token: token))
    |> Mailer.deliver!()
  end

  defp body(params) do
    url = url(~p"/password-reset/#{params[:token]}")

    """
    <p>Click this link to reset your password:</p>
    <p><a href="#{url}">#{url}</a></p>
    """
  end
end
