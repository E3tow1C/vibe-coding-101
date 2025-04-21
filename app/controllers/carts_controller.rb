class CartsController < ApplicationController
  before_action :authenticate_user!, only: [ :add_item ]

  def show
    @cart = Cart.find_by(id: params[:id])

    if @cart.nil?
      flash[:alert] = "Cart not found"
      redirect_to root_path
    end
  end

  def add_item
    product = Product.find_by(id: params[:product_id])

    if product.nil?
      flash[:alert] = "Product not found"
      redirect_back(fallback_location: products_path)
      return
    end

    # Find or create cart for the current user
    cart = current_user.cart || current_user.create_cart

    # Find or initialize a new cart item
    cart_item = cart.cart_items.find_or_initialize_by(product_id: product.id)

    if cart_item.new_record?
      cart_item.quantity = 1
    else
      cart_item.quantity += 1
    end

    if cart_item.save
      flash[:notice] = "#{product.name} was added to your cart"
    else
      flash[:alert] = "Could not add product to cart"
    end

    redirect_back(fallback_location: product_path(product))
  end
end
