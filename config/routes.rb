Rails.application.routes.draw do
  get("/", { :controller => "item_controller", :action => "index" })
end
