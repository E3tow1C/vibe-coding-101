class CartItemsController < ApplicationController
  before_action :authenticate_user!

  def destroy
    @cart_item = CartItem.find_by(id: params[:id])

    if @cart_item.nil?
      flash[:alert] = "Item not found"
      redirect_back(fallback_location: root_path)
      return
    end

    # Ensure the cart belongs to the current user for security
    if @cart_item.cart.user != current_user
      flash[:alert] = "You don't have permission to modify this cart"
      redirect_back(fallback_location: root_path)
      return
    end

    product_name = @cart_item.product.name

    if @cart_item.destroy
      flash[:notice] = "#{product_name} was removed from your cart"
    else
      flash[:alert] = "Could not remove item from cart"
    end

    redirect_back(fallback_location: cart_path(@cart_item.cart))
  end
end
