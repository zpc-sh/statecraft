defmodule StatecraftWeb.AshTypescriptRpcController do
  use StatecraftWeb, :controller

  def run(conn, params) do
    result = AshTypescript.Rpc.run_action(:statecraft, conn, params)
    json(conn, result)
  end

  def validate(conn, params) do
    result = AshTypescript.Rpc.validate_action(:statecraft, conn, params)
    json(conn, result)
  end
end
