# frozen_string_literal: true

class Api::V1::TaxesAndFeesController < Api::V1::BaseController
  before_action :set_tax, only: %i[show update destroy]

  def index
    authorize! :read, TaxAndFee
    taxes = ActsAsTenant.current_tenant.taxes_and_fees
    render json: { data: serialize(taxes) }
  end

  def show
    authorize! :read, @tax
    render json: { data: serialize(@tax) }
  end

  def create
    authorize! :create, TaxAndFee
    tax = ActsAsTenant.current_tenant.taxes_and_fees.new(tax_params)
    if tax.save
      render json: { data: serialize(tax) }, status: :created
    else
      render json: { errors: tax.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    authorize! :update, @tax
    if @tax.update(tax_params)
      render json: { data: serialize(@tax) }
    else
      render json: { errors: @tax.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    authorize! :destroy, @tax
    @tax.discard
    head :no_content
  end

  private

  def set_tax
    @tax = ActsAsTenant.current_tenant.taxes_and_fees.find(params[:id])
  end

  def tax_params
    params.require(:tax_and_fee).permit(:name, :calculation_type, :rate, :type, :is_active, :is_default, :description)
  end
end
