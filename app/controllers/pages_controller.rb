class PagesController < ApplicationController
  def index
    @menuproduct = MenuProduct.all;
  end
end
