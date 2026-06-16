class ReviewsController < ApplicationController
  before_action :authenticate_user!, only: [:create]

  def create
    @event = Event.find(params[:event_id])
    @review = @event.reviews.build(review_params)
    @review.user = current_user
    
    if @review.save!
      redirect_to @event, notice: "Thank you for your review!", status: :see_other
    else
      redirect_to @event, alert: @review.errors.full_messages.to_sentence, status: :see_other
    end
  end

  private

  def review_params
    params.require(:review).permit(:rating, :comment, :event_id)
  end
end