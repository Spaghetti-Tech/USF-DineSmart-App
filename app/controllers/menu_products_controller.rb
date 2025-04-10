class MenuProductsController < ApplicationController
    def show
        @menuproduct = MenuProduct.find(params[:id])
    end
end