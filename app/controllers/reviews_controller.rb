class ReviewsController < ApplicationController
    def new
        @menuproduct = MenuProduct.find(params[:menu_product_id])
    end

    def create
        @review = Review.new(review_params)
        if @review.save
            redirect_to root_path, notice: 'Review added successfully!'
        else
            redirect_back fallback_location: root_path, alert: 'Failed to add review.'
        end
    end

    private
    def review_params
        params.permit(:user_id, :menu_product_id, :content, :rating)
    end

end