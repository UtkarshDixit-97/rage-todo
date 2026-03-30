class ApplicationResource
  include Alba::Resource

  root_key :data, :data
  transform_keys :lower_camel
end
