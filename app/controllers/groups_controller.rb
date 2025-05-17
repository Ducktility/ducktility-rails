class GroupsController < ApplicationController
  before_action :set_group, only: [ :index ]
  def index
    @groups
  end

  private
  def set_group
    @groups = Group.where(group_type: params[:group_type])
  end
end
