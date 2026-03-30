Rage.routes.draw do
  root to: ->(env) { [200, {}, ["It works!"]] }
  scope path: "api/v1" do
    resources :items, only: %i[index create]
  end
  mount Rage::OpenAPI.application, at: "/publicapi"
  mount Rage::Cable.application, at: "/cable"
end
