defmodule Statecraft.Accounts.User.Senders.SendNewUserConfirmationEmail do
  @moduledoc """
  Sends an email for a new user to confirm their email address.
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
    |> subject("Confirm your email address")
    |> html_body(body(token: token))
    |> Mailer.deliver!()
  end

  defp body(params) do
    url = url(~p"/confirm_new_user/#{params[:token]}")

    """
    <p>Click this link to confirm your email:</p>
    <p><a href="#{url}">#{url}</a></p>
    """
  end
end
