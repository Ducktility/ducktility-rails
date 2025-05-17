ActiveAdmin.register Artist do
  # Specify parameters which should be permitted for assignment
  permit_params :name, :group_id, :profile_image

  # or consider:
  #
  # permit_params do
  #   permitted = [:name, :group_id]
  #   permitted << :other if params[:action] == 'create' && current_user.admin?
  #   permitted
  # end

  # For security, limit the actions that should be available
  actions :all, except: []

  # Add or remove columns to toggle their visibility in the index action
  index do
    selectable_column
    id_column
    column :name
    column :group
    column :profile_image do |artist|
      if artist.profile_image.attached?
        image_tag Rails.application.routes.url_helpers.rails_blob_path(artist.profile_image), style: "width: 100px; height: 100px; object-fit: cover;"
      else
        "No image attached"
      end
    end
    actions
  end

  # Add or remove rows to toggle their visibility in the show action
  show do
    attributes_table_for(resource) do
      row :id
      row :name
      row :group
      row :profile_image do
        if resource.profile_image.attached?
          image_tag blob_url(resource.profile_image, host: "localhost:3000", protocol: "http"), style: "width: 100px; height: 100px; object-fit: cover; border-radius: 50%;"
        else
          "No image attached"
        end
      end
    end
  end

  # Add or remove fields to toggle their visibility in the form
  form do |f|
    f.semantic_errors(*f.object.errors.attribute_names)
    f.inputs do
      f.input :name
      f.input :group, as: :select, collection: Group.all.map { |group| [ group.name, group.id ] }
      f.input :profile_image, as: :file, hint: f.object.profile_image.present? ? image_tag(blob_url(f.object.profile_image, host: "localhost:3000", protocol: "http"), style: "width: 100px; height: 100px; object-fit: cover; border-radius: 50%;") : "No image attached"
    end
    f.actions
  end
end
