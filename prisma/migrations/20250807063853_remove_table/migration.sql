/*
  Warnings:

  - You are about to drop the column `planId` on the `Tenant` table. All the data in the column will be lost.
  - You are about to drop the column `tenantSettingsId` on the `Tenant` table. All the data in the column will be lost.
  - You are about to drop the `AttributeGroup` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `AttributeOption` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `AttributeTemplate` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `AuditLog` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `Cart` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `CartItem` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `Category` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `Coupon` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `Customer` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `Discount` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `Feature` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `Notification` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `Order` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `OrderItem` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `Page` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `Permission` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `Plan` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `Product` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `ProductAttribute` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `ProductImage` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `ProductVariant` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `Refund` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `Return` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `Role` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `SalesAnalytics` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `Section` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `ShippingRate` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `ShippingZone` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `Subscription` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `TaxRule` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `TenantSettings` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `User` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `_PlanFeatures` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `_ProductCategories` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `_RolePermissions` table. If the table is not empty, all the data it contains will be lost.
  - Added the required column `type` to the `Tenant` table without a default value. This is not possible if the table is not empty.

*/
-- CreateEnum
CREATE TYPE "TenantType" AS ENUM ('OWNER', 'MERCHANT');

-- DropForeignKey
ALTER TABLE "AttributeGroup" DROP CONSTRAINT "AttributeGroup_templateId_fkey";

-- DropForeignKey
ALTER TABLE "AttributeGroup" DROP CONSTRAINT "AttributeGroup_tenantId_fkey";

-- DropForeignKey
ALTER TABLE "AttributeOption" DROP CONSTRAINT "AttributeOption_attributeGroupId_fkey";

-- DropForeignKey
ALTER TABLE "AttributeTemplate" DROP CONSTRAINT "AttributeTemplate_tenantId_fkey";

-- DropForeignKey
ALTER TABLE "Cart" DROP CONSTRAINT "Cart_userId_fkey";

-- DropForeignKey
ALTER TABLE "CartItem" DROP CONSTRAINT "CartItem_cartId_fkey";

-- DropForeignKey
ALTER TABLE "CartItem" DROP CONSTRAINT "CartItem_productId_fkey";

-- DropForeignKey
ALTER TABLE "CartItem" DROP CONSTRAINT "CartItem_variantId_fkey";

-- DropForeignKey
ALTER TABLE "Category" DROP CONSTRAINT "Category_parentId_fkey";

-- DropForeignKey
ALTER TABLE "Coupon" DROP CONSTRAINT "Coupon_discountId_fkey";

-- DropForeignKey
ALTER TABLE "Order" DROP CONSTRAINT "Order_customerId_fkey";

-- DropForeignKey
ALTER TABLE "Order" DROP CONSTRAINT "Order_shippingRateId_fkey";

-- DropForeignKey
ALTER TABLE "Order" DROP CONSTRAINT "Order_tenantId_fkey";

-- DropForeignKey
ALTER TABLE "OrderItem" DROP CONSTRAINT "OrderItem_orderId_fkey";

-- DropForeignKey
ALTER TABLE "OrderItem" DROP CONSTRAINT "OrderItem_productId_fkey";

-- DropForeignKey
ALTER TABLE "OrderItem" DROP CONSTRAINT "OrderItem_variantId_fkey";

-- DropForeignKey
ALTER TABLE "Page" DROP CONSTRAINT "Page_tenantId_fkey";

-- DropForeignKey
ALTER TABLE "Product" DROP CONSTRAINT "Product_tenantId_fkey";

-- DropForeignKey
ALTER TABLE "ProductAttribute" DROP CONSTRAINT "ProductAttribute_optionId_fkey";

-- DropForeignKey
ALTER TABLE "ProductAttribute" DROP CONSTRAINT "ProductAttribute_variantId_fkey";

-- DropForeignKey
ALTER TABLE "ProductImage" DROP CONSTRAINT "ProductImage_productId_fkey";

-- DropForeignKey
ALTER TABLE "ProductVariant" DROP CONSTRAINT "ProductVariant_productId_fkey";

-- DropForeignKey
ALTER TABLE "Refund" DROP CONSTRAINT "Refund_orderId_fkey";

-- DropForeignKey
ALTER TABLE "Refund" DROP CONSTRAINT "Refund_tenantId_fkey";

-- DropForeignKey
ALTER TABLE "Return" DROP CONSTRAINT "Return_orderId_fkey";

-- DropForeignKey
ALTER TABLE "Return" DROP CONSTRAINT "Return_orderItemId_fkey";

-- DropForeignKey
ALTER TABLE "Return" DROP CONSTRAINT "Return_refundId_fkey";

-- DropForeignKey
ALTER TABLE "Return" DROP CONSTRAINT "Return_tenantId_fkey";

-- DropForeignKey
ALTER TABLE "Section" DROP CONSTRAINT "Section_pageId_fkey";

-- DropForeignKey
ALTER TABLE "ShippingRate" DROP CONSTRAINT "ShippingRate_shippingZoneId_fkey";

-- DropForeignKey
ALTER TABLE "ShippingZone" DROP CONSTRAINT "ShippingZone_tenantId_fkey";

-- DropForeignKey
ALTER TABLE "Tenant" DROP CONSTRAINT "Tenant_planId_fkey";

-- DropForeignKey
ALTER TABLE "Tenant" DROP CONSTRAINT "Tenant_tenantSettingsId_fkey";

-- DropForeignKey
ALTER TABLE "User" DROP CONSTRAINT "User_roleId_fkey";

-- DropForeignKey
ALTER TABLE "User" DROP CONSTRAINT "User_tenantId_fkey";

-- DropForeignKey
ALTER TABLE "_PlanFeatures" DROP CONSTRAINT "_PlanFeatures_A_fkey";

-- DropForeignKey
ALTER TABLE "_PlanFeatures" DROP CONSTRAINT "_PlanFeatures_B_fkey";

-- DropForeignKey
ALTER TABLE "_ProductCategories" DROP CONSTRAINT "_ProductCategories_A_fkey";

-- DropForeignKey
ALTER TABLE "_ProductCategories" DROP CONSTRAINT "_ProductCategories_B_fkey";

-- DropForeignKey
ALTER TABLE "_RolePermissions" DROP CONSTRAINT "_RolePermissions_A_fkey";

-- DropForeignKey
ALTER TABLE "_RolePermissions" DROP CONSTRAINT "_RolePermissions_B_fkey";

-- DropIndex
DROP INDEX "Tenant_tenantSettingsId_key";

-- AlterTable
ALTER TABLE "Tenant" DROP COLUMN "planId",
DROP COLUMN "tenantSettingsId",
ADD COLUMN     "type" "TenantType" NOT NULL;

-- DropTable
DROP TABLE "AttributeGroup";

-- DropTable
DROP TABLE "AttributeOption";

-- DropTable
DROP TABLE "AttributeTemplate";

-- DropTable
DROP TABLE "AuditLog";

-- DropTable
DROP TABLE "Cart";

-- DropTable
DROP TABLE "CartItem";

-- DropTable
DROP TABLE "Category";

-- DropTable
DROP TABLE "Coupon";

-- DropTable
DROP TABLE "Customer";

-- DropTable
DROP TABLE "Discount";

-- DropTable
DROP TABLE "Feature";

-- DropTable
DROP TABLE "Notification";

-- DropTable
DROP TABLE "Order";

-- DropTable
DROP TABLE "OrderItem";

-- DropTable
DROP TABLE "Page";

-- DropTable
DROP TABLE "Permission";

-- DropTable
DROP TABLE "Plan";

-- DropTable
DROP TABLE "Product";

-- DropTable
DROP TABLE "ProductAttribute";

-- DropTable
DROP TABLE "ProductImage";

-- DropTable
DROP TABLE "ProductVariant";

-- DropTable
DROP TABLE "Refund";

-- DropTable
DROP TABLE "Return";

-- DropTable
DROP TABLE "Role";

-- DropTable
DROP TABLE "SalesAnalytics";

-- DropTable
DROP TABLE "Section";

-- DropTable
DROP TABLE "ShippingRate";

-- DropTable
DROP TABLE "ShippingZone";

-- DropTable
DROP TABLE "Subscription";

-- DropTable
DROP TABLE "TaxRule";

-- DropTable
DROP TABLE "TenantSettings";

-- DropTable
DROP TABLE "User";

-- DropTable
DROP TABLE "_PlanFeatures";

-- DropTable
DROP TABLE "_ProductCategories";

-- DropTable
DROP TABLE "_RolePermissions";

-- DropEnum
DROP TYPE "AppliesTo";

-- DropEnum
DROP TYPE "CouponStatus";

-- DropEnum
DROP TYPE "DiscountType";

-- DropEnum
DROP TYPE "OrderStatus";

-- DropEnum
DROP TYPE "PageStatus";

-- DropEnum
DROP TYPE "PaymentMethod";

-- DropEnum
DROP TYPE "RefundStatus";

-- DropEnum
DROP TYPE "ReturnStatus";

-- DropEnum
DROP TYPE "RoleName";

-- DropEnum
DROP TYPE "SectionType";
