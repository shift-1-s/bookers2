class RelationshipsController < ApplicationController
  def create
    following = Current.user.relationships.build(followed_id: params[:user_id])
    following.save
    redirect_to request.referer
  end

  def destroy
    following = Current.user.relationships.find_by(followed_id: params[:user_id])
    following.destroy
    redirect_to request.referer
  end
end
