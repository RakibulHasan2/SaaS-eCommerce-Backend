/*
  Warnings:

  - You are about to drop the column `name` on the `business_profiles` table. All the data in the column will be lost.
  - You are about to drop the column `trade_license` on the `business_profiles` table. All the data in the column will be lost.
  - You are about to drop the column `feature` on the `features` table. All the data in the column will be lost.
  - You are about to drop the column `interval` on the `plans` table. All the data in the column will be lost.
  - You are about to drop the column `price` on the `plans` table. All the data in the column will be lost.
  - You are about to drop the column `tenant_type` on the `plans` table. All the data in the column will be lost.
  - You are about to drop the column `name` on the `tenants` table. All the data in the column will be lost.
  - A unique constraint covering the columns `[planId,featureId]` on the table `plan_features` will be added. If there are existing duplicate values, this will fail.
  - Added the required column `businessName` to the `business_profiles` table without a default value. This is not possible if the table is not empty.
  - Added the required column `legalName` to the `business_profiles` table without a default value. This is not possible if the table is not empty.
  - Added the required column `name` to the `features` table without a default value. This is not possible if the table is not empty.
  - Added the required column `tenantType` to the `plans` table without a default value. This is not possible if the table is not empty.
  - Added the required column `provider` to the `subscriptions` table without a default value. This is not possible if the table is not empty.

*/
-- CreateEnum
CREATE TYPE "ReviewStatus" AS ENUM ('PENDING', 'APPROVED', 'REJECTED', 'FLAGGED', 'HIDDEN');

-- CreateEnum
CREATE TYPE "PixelProvider" AS ENUM ('FACEBOOK');

-- CreateEnum
CREATE TYPE "PaymentProvider" AS ENUM ('STRIPE', 'SSLCOMMERZ');

-- CreateEnum
CREATE TYPE "ImageType" AS ENUM ('COVER', 'GALLERY', 'VARIANT', 'THUMBNAIL');

-- CreateEnum
CREATE TYPE "OrderStatus" AS ENUM ('PENDING', 'CONFIRMED', 'PAID', 'PROCESSING', 'SHIPPED', 'DELIVERED', 'CANCELLED', 'REFUNDED', 'FAILED');

-- CreateEnum
CREATE TYPE "PaymentStatus" AS ENUM ('PENDING', 'PAID', 'FAILED', 'REFUNDED', 'CANCELLED');

-- CreateEnum
CREATE TYPE "DiscountType" AS ENUM ('PERCENTAGE', 'FIXED', 'FREE_SHIPPING');

-- CreateEnum
CREATE TYPE "CouponStatus" AS ENUM ('ACTIVE', 'EXPIRED', 'REDEEMED', 'DISABLED');

-- CreateEnum
CREATE TYPE "AppliesTo" AS ENUM ('PRODUCT', 'ORDER');

-- CreateEnum
CREATE TYPE "PaymentMethod" AS ENUM ('CREDIT_CARD', 'PAYPAL', 'STRIPE', 'CASH_ON_DELIVERY', 'MOBILE_BILLING');

-- CreateEnum
CREATE TYPE "ReturnStatus" AS ENUM ('REQUESTED', 'APPROVED', 'RECEIVED', 'REJECTED', 'PROCESSING', 'COMPLETED');

-- CreateEnum
CREATE TYPE "ReturnType" AS ENUM ('REFUND', 'EXCHANGE', 'STORE_CREDIT', 'REPAIR');

-- CreateEnum
CREATE TYPE "RefundStatus" AS ENUM ('PENDING', 'APPROVED', 'PROCESSED', 'FAILED');

-- CreateEnum
CREATE TYPE "PageStatus" AS ENUM ('DRAFT', 'PUBLISHED');

-- CreateEnum
CREATE TYPE "SectionType" AS ENUM ('HERO', 'PRODUCT_GRID', 'TESTIMONIAL', 'BLOG', 'CUSTOM', 'CTA', 'FAQ', 'GALLERY');

-- CreateEnum
CREATE TYPE "UserStatus" AS ENUM ('ACTIVE', 'SUSPENDED');

-- CreateEnum
CREATE TYPE "ProductStatus" AS ENUM ('DRAFT', 'ACTIVE', 'INACTIVE');

-- CreateEnum
CREATE TYPE "ProductVisibility" AS ENUM ('VISIBLE', 'HIDDEN');

-- CreateEnum
CREATE TYPE "CustomerStatus" AS ENUM ('ACTIVE', 'INACTIVE', 'BLOCKED');

-- CreateEnum
CREATE TYPE "NotificationType" AS ENUM ('EMAIL', 'SMS', 'IN_APP');

-- CreateEnum
CREATE TYPE "NotificationStatus" AS ENUM ('PENDING', 'SENT', 'DELIVERED', 'FAILED', 'CANCELLED');

-- CreateEnum
CREATE TYPE "RecipientType" AS ENUM ('USER', 'CUSTOMER', 'ALL', 'ROLE');

-- CreateEnum
CREATE TYPE "AuditAction" AS ENUM ('CREATE', 'UPDATE', 'DELETE', 'LOGIN', 'LOGOUT', 'EXPORT', 'IMPORT', 'PAYMENT', 'REFUND', 'SHIPPING', 'RETURN');

-- CreateEnum
CREATE TYPE "DeliveryService" AS ENUM ('STEADFAST', 'PATHAO', 'REDX');

-- CreateEnum
CREATE TYPE "DeliveryStatus" AS ENUM ('NOT_SHIPPED', 'PENDING', 'PICKED_UP', 'IN_TRANSIT', 'OUT_FOR_DELIVERY', 'DELIVERED', 'DELIVERY_FAILED', 'RETURNED_TO_SENDER', 'CANCELLED', 'LOST', 'DAMAGED');

-- CreateEnum
CREATE TYPE "DeliveryType" AS ENUM ('REGULAR', 'EXPRESS', 'SAME_DAY', 'NEXT_DAY', 'OVERNIGHT');

-- CreateEnum
CREATE TYPE "PackageType" AS ENUM ('REGULAR', 'FRAGILE', 'LIQUID', 'DOCUMENTS', 'ELECTRONICS', 'CLOTHING', 'FOOD', 'BOOKS');

-- AlterTable
ALTER TABLE "business_profiles" DROP COLUMN "name",
DROP COLUMN "trade_license",
ADD COLUMN     "address" TEXT,
ADD COLUMN     "businessName" TEXT NOT NULL,
ADD COLUMN     "city" TEXT,
ADD COLUMN     "country" TEXT,
ADD COLUMN     "description" TEXT,
ADD COLUMN     "legalName" TEXT NOT NULL,
ADD COLUMN     "postalCode" TEXT,
ADD COLUMN     "state" TEXT,
ADD COLUMN     "tradeLicense" TEXT;

-- AlterTable
ALTER TABLE "features" DROP COLUMN "feature",
ADD COLUMN     "name" TEXT NOT NULL;

-- AlterTable
ALTER TABLE "plans" DROP COLUMN "interval",
DROP COLUMN "price",
DROP COLUMN "tenant_type",
ADD COLUMN     "tenantType" "TenantType" NOT NULL;

-- AlterTable
ALTER TABLE "subscriptions" ADD COLUMN     "amount" DECIMAL(10,2),
ADD COLUMN     "currency" TEXT NOT NULL DEFAULT 'BDT',
ADD COLUMN     "lastPaidAt" TIMESTAMP(3),
ADD COLUMN     "nextBillingDate" TIMESTAMP(3),
ADD COLUMN     "providerMeta" JSONB,
DROP COLUMN "provider",
ADD COLUMN     "provider" "PaymentProvider" NOT NULL;

-- AlterTable
ALTER TABLE "tenants" DROP COLUMN "name";

-- CreateTable
CREATE TABLE "plan_price" (
    "id" TEXT NOT NULL,
    "planId" TEXT NOT NULL,
    "interval" "PlanInterval" NOT NULL,
    "price" DECIMAL(10,2) NOT NULL,

    CONSTRAINT "plan_price_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "users" (
    "id" TEXT NOT NULL,
    "userProfileId" TEXT NOT NULL,
    "password" TEXT NOT NULL,
    "tenantId" TEXT NOT NULL,
    "tenantType" "TenantType" NOT NULL,
    "status" "UserStatus" NOT NULL DEFAULT 'ACTIVE',
    "lastLoginAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "users_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "user_profile" (
    "id" TEXT NOT NULL,
    "email" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "avatar" TEXT,
    "address" TEXT,
    "city" TEXT,
    "state" TEXT,
    "postalCode" TEXT,
    "country" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "user_profile_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "modules" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "modules_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "permissions" (
    "id" TEXT NOT NULL,
    "code" TEXT NOT NULL,
    "moduleId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "permissions_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "role_permissions" (
    "id" TEXT NOT NULL,
    "roleId" TEXT NOT NULL,
    "permissionId" TEXT NOT NULL,

    CONSTRAINT "role_permissions_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "roles" (
    "id" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "roles_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "attribute_group" (
    "id" TEXT NOT NULL,
    "tenantId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "attribute_group_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "attribute_option" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "value" TEXT,
    "attributeGroupId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "attribute_option_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "product_attribute_option" (
    "id" TEXT NOT NULL,
    "productId" TEXT NOT NULL,
    "attributeOptionId" TEXT NOT NULL,
    "stock" INTEGER NOT NULL DEFAULT 0,
    "lowStockAlert" INTEGER NOT NULL DEFAULT 5,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "product_attribute_option_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "product_attribute_group" (
    "id" TEXT NOT NULL,
    "productId" TEXT NOT NULL,
    "groupId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "product_attribute_group_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "product" (
    "id" TEXT NOT NULL,
    "tenantId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "shortDescription" TEXT,
    "sku" TEXT NOT NULL,
    "costPrice" DECIMAL(10,2) NOT NULL,
    "sellingPrice" DECIMAL(10,2) NOT NULL,
    "compareAtPrice" DECIMAL(10,2),
    "status" "ProductStatus" NOT NULL DEFAULT 'DRAFT',
    "visibility" "ProductVisibility" NOT NULL DEFAULT 'VISIBLE',
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "metaTitle" TEXT,
    "metaDescription" TEXT,
    "tags" TEXT[],
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "product_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "category" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "parentId" TEXT,
    "metaTitle" TEXT,
    "metaDescription" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "category_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "product_image" (
    "id" TEXT NOT NULL,
    "productId" TEXT NOT NULL,
    "url" TEXT NOT NULL,
    "type" "ImageType" NOT NULL,
    "position" INTEGER NOT NULL DEFAULT 0,
    "altText" TEXT,
    "caption" TEXT,
    "size" INTEGER,
    "width" INTEGER,
    "height" INTEGER,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "product_image_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "customer" (
    "id" TEXT NOT NULL,
    "tenantId" TEXT NOT NULL,
    "email" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "phone" TEXT,
    "address" TEXT,
    "city" TEXT,
    "state" TEXT,
    "postalCode" TEXT,
    "country" TEXT,
    "firstOrderAt" TIMESTAMP(3),
    "lastOrderAt" TIMESTAMP(3),
    "status" "CustomerStatus" NOT NULL DEFAULT 'ACTIVE',
    "emailMarketing" BOOLEAN NOT NULL DEFAULT true,
    "smsMarketing" BOOLEAN NOT NULL DEFAULT false,

    CONSTRAINT "customer_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "cart" (
    "id" TEXT NOT NULL,
    "clientId" TEXT NOT NULL,
    "productId" TEXT NOT NULL,
    "quantity" INTEGER NOT NULL DEFAULT 1,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "cart_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Discount" (
    "id" TEXT NOT NULL,
    "tenantId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "type" "DiscountType" NOT NULL,
    "value" DECIMAL(10,2) NOT NULL,
    "minimumAmount" DECIMAL(10,2),
    "maximumDiscount" DECIMAL(10,2),
    "usageLimit" INTEGER,
    "usageCount" INTEGER NOT NULL DEFAULT 0,
    "usageLimitPerUser" INTEGER,
    "active" BOOLEAN NOT NULL DEFAULT true,
    "appliesTo" "AppliesTo" NOT NULL,
    "productIds" TEXT[],
    "startsAt" TIMESTAMP(3),
    "endsAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Discount_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "coupon" (
    "id" TEXT NOT NULL,
    "code" TEXT NOT NULL,
    "discountId" TEXT NOT NULL,
    "usageLimit" INTEGER,
    "usedCount" INTEGER NOT NULL DEFAULT 0,
    "expiresAt" TIMESTAMP(3),
    "status" "CouponStatus" NOT NULL,
    "tenantId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "coupon_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tax_rule" (
    "id" TEXT NOT NULL,
    "tenantId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "rate" DECIMAL(5,4) NOT NULL,
    "appliesTo" "AppliesTo" NOT NULL,
    "region" TEXT,
    "isDefault" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "tax_rule_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "order" (
    "id" TEXT NOT NULL,
    "orderId" TEXT NOT NULL,
    "clientId" TEXT NOT NULL,
    "tenantId" TEXT NOT NULL,
    "subtotal" DECIMAL(12,2) NOT NULL,
    "discountTotal" DECIMAL(12,2) NOT NULL DEFAULT 0,
    "taxTotal" DECIMAL(12,2) NOT NULL DEFAULT 0,
    "shippingFee" DECIMAL(12,2) NOT NULL DEFAULT 0,
    "total" DECIMAL(12,2) NOT NULL,
    "status" "OrderStatus" NOT NULL DEFAULT 'PENDING',
    "paymentStatus" "PaymentStatus" NOT NULL DEFAULT 'PENDING',
    "couponCode" TEXT,
    "discountId" TEXT,
    "PaymentMethod" "PaymentMethod" NOT NULL,
    "shippingAddress" JSONB,
    "estimatedDelivery" TIMESTAMP(3),
    "actualDelivery" TIMESTAMP(3),
    "trackingNumber" TEXT,
    "notes" TEXT,
    "customerNotes" TEXT,
    "customerId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deliveryProviderId" TEXT,

    CONSTRAINT "order_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "order_item" (
    "id" TEXT NOT NULL,
    "orderId" TEXT NOT NULL,
    "productId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "sku" TEXT NOT NULL,
    "quantity" INTEGER NOT NULL,
    "unitPrice" DECIMAL(10,2) NOT NULL,
    "total" DECIMAL(10,2) NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "order_item_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "return" (
    "id" TEXT NOT NULL,
    "returnId" TEXT NOT NULL,
    "tenantId" TEXT NOT NULL,
    "orderId" TEXT NOT NULL,
    "orderItemId" TEXT,
    "description" TEXT,
    "reason" TEXT NOT NULL,
    "quantity" INTEGER NOT NULL DEFAULT 1,
    "status" "ReturnStatus" NOT NULL DEFAULT 'REQUESTED',
    "returnType" "ReturnType" NOT NULL DEFAULT 'REFUND',
    "refundAmount" DECIMAL(10,2),
    "requestedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "approvedAt" TIMESTAMP(3),
    "receivedAt" TIMESTAMP(3),
    "processedAt" TIMESTAMP(3),
    "returnShippingCost" DECIMAL(10,2),
    "trackingNumber" TEXT,
    "refundId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "return_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "refund" (
    "id" TEXT NOT NULL,
    "refundId" TEXT NOT NULL,
    "tenantId" TEXT NOT NULL,
    "orderId" TEXT NOT NULL,
    "amount" DECIMAL(10,2) NOT NULL,
    "status" "RefundStatus" NOT NULL DEFAULT 'PENDING',
    "paymentId" TEXT,
    "processedAt" TIMESTAMP(3),
    "completedAt" TIMESTAMP(3),
    "failedAt" TIMESTAMP(3),
    "processedBy" TEXT,
    "reason" TEXT,
    "notes" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "refund_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "sales_analytics" (
    "id" TEXT NOT NULL,
    "tenantId" TEXT NOT NULL,
    "date" DATE NOT NULL,
    "year" INTEGER NOT NULL,
    "month" INTEGER NOT NULL,
    "day" INTEGER NOT NULL,
    "totalOrders" INTEGER NOT NULL,
    "totalRevenue" DECIMAL(12,2) NOT NULL,
    "averageOrderValue" DECIMAL(10,2) NOT NULL,
    "newCustomers" INTEGER NOT NULL DEFAULT 0,
    "returningCustomers" INTEGER NOT NULL DEFAULT 0,
    "topSellingProducts" JSONB,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "sales_analytics_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "notification" (
    "id" TEXT NOT NULL,
    "tenantId" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "message" TEXT NOT NULL,
    "type" "NotificationType" NOT NULL,
    "recipientType" "RecipientType" NOT NULL,
    "recipientId" TEXT,
    "status" "NotificationStatus" NOT NULL DEFAULT 'PENDING',
    "sentAt" TIMESTAMP(3),
    "deliveredAt" TIMESTAMP(3),
    "readAt" TIMESTAMP(3),
    "expiresAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "notification_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "audit_log" (
    "id" TEXT NOT NULL,
    "tenantId" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "action" "AuditAction" NOT NULL,
    "resource" TEXT NOT NULL,
    "resourceId" TEXT,
    "oldValues" JSONB,
    "newValues" JSONB,
    "changes" JSONB,
    "endpoint" TEXT,
    "method" TEXT,
    "meta" JSONB NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "audit_log_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tenant_settings" (
    "id" TEXT NOT NULL,
    "logoUrl" TEXT,
    "faviconUrl" TEXT,
    "brandColors" JSONB,
    "theme" JSONB NOT NULL,
    "navbar" JSONB NOT NULL,
    "footer" JSONB NOT NULL,
    "currency" TEXT NOT NULL DEFAULT 'BDT',
    "timezone" TEXT NOT NULL DEFAULT 'UTC',
    "dateFormat" TEXT NOT NULL DEFAULT 'MM/DD/YYYY',
    "numberFormat" TEXT NOT NULL DEFAULT 'en-US',
    "seoSettings" JSONB,
    "tenantId" TEXT,
    "termsOfService" TEXT,
    "privacyPolicy" TEXT,
    "returnPolicy" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "tenant_settings_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "page" (
    "id" TEXT NOT NULL,
    "tenantId" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "metaTitle" TEXT,
    "metaDescription" TEXT,
    "excerpt" TEXT,
    "parentId" TEXT,
    "template" TEXT,
    "sortOrder" INTEGER NOT NULL DEFAULT 0,
    "publishedAt" TIMESTAMP(3),
    "status" "PageStatus" NOT NULL DEFAULT 'DRAFT',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "page_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "section" (
    "id" TEXT NOT NULL,
    "pageId" TEXT NOT NULL,
    "type" "SectionType" NOT NULL,
    "template" TEXT NOT NULL,
    "name" TEXT,
    "isVisible" BOOLEAN NOT NULL DEFAULT true,
    "content" JSONB NOT NULL,
    "position" INTEGER NOT NULL,
    "mobileConfig" JSONB,
    "tabletConfig" JSONB,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "section_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "payment_gateway" (
    "id" TEXT NOT NULL,
    "tenantId" TEXT NOT NULL,
    "provider" "PaymentProvider" NOT NULL,
    "name" TEXT NOT NULL,
    "config" JSONB NOT NULL,
    "isActive" BOOLEAN NOT NULL DEFAULT false,
    "isDefault" BOOLEAN NOT NULL DEFAULT false,
    "supportedMethods" TEXT[],
    "supportedCurrencies" TEXT[] DEFAULT ARRAY['BDT']::TEXT[],
    "minAmount" DECIMAL(10,2),
    "maxAmount" DECIMAL(10,2),
    "lastHealthCheck" TIMESTAMP(3),
    "isHealthy" BOOLEAN NOT NULL DEFAULT true,
    "errorCount" INTEGER NOT NULL DEFAULT 0,

    CONSTRAINT "payment_gateway_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "review" (
    "id" TEXT NOT NULL,
    "tenantId" TEXT NOT NULL,
    "productId" TEXT NOT NULL,
    "customerId" TEXT NOT NULL,
    "rating" INTEGER NOT NULL,
    "title" TEXT,
    "comment" TEXT NOT NULL,
    "pros" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "cons" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "orderId" TEXT,
    "isVerifiedPurchase" BOOLEAN NOT NULL DEFAULT false,
    "status" "ReviewStatus" NOT NULL DEFAULT 'PENDING',
    "moderatedBy" TEXT,
    "moderatedAt" TIMESTAMP(3),
    "moderationNotes" TEXT,
    "helpfulCount" INTEGER NOT NULL DEFAULT 0,
    "notHelpfulCount" INTEGER NOT NULL DEFAULT 0,
    "reportCount" INTEGER NOT NULL DEFAULT 0,
    "reviewerName" TEXT,
    "isAnonymous" BOOLEAN NOT NULL DEFAULT false,
    "images" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "videos" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "publishedAt" TIMESTAMP(3),
    "deletedAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "review_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "marketing_pixel" (
    "id" TEXT NOT NULL,
    "tenantId" TEXT NOT NULL,
    "provider" "PixelProvider" NOT NULL,
    "name" TEXT NOT NULL,
    "pixelId" TEXT NOT NULL,
    "config" JSONB,
    "enabledEvents" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "customParameters" JSONB,
    "conversionValue" DECIMAL(10,2),
    "currency" TEXT NOT NULL DEFAULT 'BDT',
    "isActive" BOOLEAN NOT NULL DEFAULT false,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "lastEventAt" TIMESTAMP(3),
    "eventCount" INTEGER NOT NULL DEFAULT 0,
    "errorCount" INTEGER NOT NULL DEFAULT 0,
    "isTestMode" BOOLEAN NOT NULL DEFAULT true,
    "testEvents" JSONB,
    "gdprCompliant" BOOLEAN NOT NULL DEFAULT false,
    "ccpaCompliant" BOOLEAN NOT NULL DEFAULT false,
    "consentRequired" BOOLEAN NOT NULL DEFAULT true,
    "conversionCount" DECIMAL(12,2) NOT NULL DEFAULT 0,
    "revenue" DECIMAL(12,2) NOT NULL DEFAULT 0,
    "deletedAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "marketing_pixel_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "delivery_provider" (
    "id" TEXT NOT NULL,
    "tenantId" TEXT NOT NULL,
    "provider" "DeliveryService" NOT NULL,
    "name" TEXT NOT NULL,
    "config" JSONB NOT NULL,
    "isActive" BOOLEAN NOT NULL DEFAULT false,
    "isDefault" BOOLEAN NOT NULL DEFAULT false,
    "supportedAreas" TEXT[],
    "supportsCOD" BOOLEAN NOT NULL DEFAULT false,
    "supportsTracking" BOOLEAN NOT NULL DEFAULT true,
    "supportsReturn" BOOLEAN NOT NULL DEFAULT false,
    "maxWeight" DECIMAL(8,3),
    "averageDeliveryTime" INTEGER,
    "successRate" DECIMAL(5,2),
    "lastSyncAt" TIMESTAMP(3),
    "baseCost" DECIMAL(10,2),
    "perKgCost" DECIMAL(10,2),
    "codFee" DECIMAL(10,2),
    "codFeePercent" DECIMAL(5,2),
    "lastHealthCheck" TIMESTAMP(3),
    "isHealthy" BOOLEAN NOT NULL DEFAULT true,
    "errorCount" INTEGER NOT NULL DEFAULT 0,
    "totalShipments" INTEGER NOT NULL DEFAULT 0,
    "isSandbox" BOOLEAN NOT NULL DEFAULT true,
    "testCredentials" JSONB,
    "deletedAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "delivery_provider_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "delivery_zone" (
    "id" TEXT NOT NULL,
    "deliveryProviderId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "code" TEXT,
    "areas" TEXT[],
    "baseCost" DECIMAL(10,2) NOT NULL,
    "perKgCost" DECIMAL(10,2),
    "codFee" DECIMAL(10,2),
    "standardDeliveryTime" INTEGER NOT NULL,
    "expressDeliveryTime" INTEGER,
    "supportsCOD" BOOLEAN NOT NULL DEFAULT false,
    "supportsExpress" BOOLEAN NOT NULL DEFAULT false,
    "supportsReturn" BOOLEAN NOT NULL DEFAULT false,
    "minWeight" DECIMAL(8,3),
    "maxWeight" DECIMAL(8,3),
    "minOrderValue" DECIMAL(10,2),
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "delivery_zone_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "shipment" (
    "id" TEXT NOT NULL,
    "shipmentNumber" TEXT NOT NULL,
    "tenantId" TEXT NOT NULL,
    "orderId" TEXT NOT NULL,
    "deliveryProviderId" TEXT NOT NULL,
    "providerTrackingId" TEXT,
    "providerShipmentId" TEXT,
    "providerReference" TEXT,
    "recipientName" TEXT NOT NULL,
    "recipientPhone" TEXT NOT NULL,
    "recipientAddress" JSONB NOT NULL,
    "weight" DECIMAL(8,3) NOT NULL,
    "dimensions" JSONB,
    "packageType" "PackageType" NOT NULL DEFAULT 'REGULAR',
    "specialInstructions" TEXT,
    "deliveryType" "DeliveryType" NOT NULL DEFAULT 'REGULAR',
    "cashOnDelivery" BOOLEAN NOT NULL DEFAULT false,
    "codAmount" DECIMAL(10,2),
    "status" "DeliveryStatus" NOT NULL DEFAULT 'PENDING',
    "trackingHistory" JSONB,
    "baseCost" DECIMAL(10,2) NOT NULL,
    "weightCost" DECIMAL(10,2) NOT NULL DEFAULT 0,
    "codFee" DECIMAL(10,2) NOT NULL DEFAULT 0,
    "totalCost" DECIMAL(10,2) NOT NULL,
    "estimatedPickup" TIMESTAMP(3),
    "actualPickup" TIMESTAMP(3),
    "estimatedDelivery" TIMESTAMP(3),
    "actualDelivery" TIMESTAMP(3),
    "deliveredTo" TEXT,
    "deliveryPhoto" TEXT,
    "recipientSignature" TEXT,
    "isReturn" BOOLEAN NOT NULL DEFAULT false,
    "returnReason" TEXT,
    "originalShipmentId" TEXT,
    "providerResponse" JSONB,
    "webhookEvents" JSONB,
    "hasIssue" BOOLEAN NOT NULL DEFAULT false,
    "issueDescription" TEXT,
    "issueResolvedAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "shipment_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "_ProductCategories" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ProductCategories_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateIndex
CREATE INDEX "plan_price_planId_idx" ON "plan_price"("planId");

-- CreateIndex
CREATE INDEX "plan_price_interval_idx" ON "plan_price"("interval");

-- CreateIndex
CREATE INDEX "users_tenantId_idx" ON "users"("tenantId");

-- CreateIndex
CREATE INDEX "users_userProfileId_idx" ON "users"("userProfileId");

-- CreateIndex
CREATE INDEX "users_status_idx" ON "users"("status");

-- CreateIndex
CREATE INDEX "users_lastLoginAt_idx" ON "users"("lastLoginAt");

-- CreateIndex
CREATE UNIQUE INDEX "user_profile_email_key" ON "user_profile"("email");

-- CreateIndex
CREATE INDEX "user_profile_email_idx" ON "user_profile"("email");

-- CreateIndex
CREATE INDEX "user_profile_country_idx" ON "user_profile"("country");

-- CreateIndex
CREATE UNIQUE INDEX "modules_name_key" ON "modules"("name");

-- CreateIndex
CREATE INDEX "modules_name_idx" ON "modules"("name");

-- CreateIndex
CREATE UNIQUE INDEX "permissions_code_key" ON "permissions"("code");

-- CreateIndex
CREATE INDEX "permissions_code_idx" ON "permissions"("code");

-- CreateIndex
CREATE INDEX "permissions_moduleId_idx" ON "permissions"("moduleId");

-- CreateIndex
CREATE INDEX "role_permissions_roleId_idx" ON "role_permissions"("roleId");

-- CreateIndex
CREATE INDEX "role_permissions_permissionId_idx" ON "role_permissions"("permissionId");

-- CreateIndex
CREATE UNIQUE INDEX "role_permissions_roleId_permissionId_key" ON "role_permissions"("roleId", "permissionId");

-- CreateIndex
CREATE UNIQUE INDEX "roles_userId_key" ON "roles"("userId");

-- CreateIndex
CREATE INDEX "roles_userId_idx" ON "roles"("userId");

-- CreateIndex
CREATE INDEX "attribute_group_tenantId_idx" ON "attribute_group"("tenantId");

-- CreateIndex
CREATE INDEX "attribute_group_tenantId_name_idx" ON "attribute_group"("tenantId", "name");

-- CreateIndex
CREATE INDEX "attribute_option_attributeGroupId_idx" ON "attribute_option"("attributeGroupId");

-- CreateIndex
CREATE INDEX "product_attribute_option_productId_idx" ON "product_attribute_option"("productId");

-- CreateIndex
CREATE INDEX "product_attribute_option_attributeOptionId_idx" ON "product_attribute_option"("attributeOptionId");

-- CreateIndex
CREATE INDEX "product_attribute_option_stock_idx" ON "product_attribute_option"("stock");

-- CreateIndex
CREATE UNIQUE INDEX "product_attribute_option_productId_attributeOptionId_key" ON "product_attribute_option"("productId", "attributeOptionId");

-- CreateIndex
CREATE INDEX "product_attribute_group_productId_idx" ON "product_attribute_group"("productId");

-- CreateIndex
CREATE INDEX "product_attribute_group_groupId_idx" ON "product_attribute_group"("groupId");

-- CreateIndex
CREATE UNIQUE INDEX "product_attribute_group_productId_groupId_key" ON "product_attribute_group"("productId", "groupId");

-- CreateIndex
CREATE UNIQUE INDEX "product_sku_key" ON "product"("sku");

-- CreateIndex
CREATE INDEX "product_tenantId_idx" ON "product"("tenantId");

-- CreateIndex
CREATE INDEX "product_sku_idx" ON "product"("sku");

-- CreateIndex
CREATE INDEX "product_tenantId_isFeatured_idx" ON "product"("tenantId", "isFeatured");

-- CreateIndex
CREATE INDEX "product_tenantId_createdAt_idx" ON "product"("tenantId", "createdAt");

-- CreateIndex
CREATE INDEX "product_sellingPrice_idx" ON "product"("sellingPrice");

-- CreateIndex
CREATE UNIQUE INDEX "category_slug_key" ON "category"("slug");

-- CreateIndex
CREATE INDEX "category_slug_idx" ON "category"("slug");

-- CreateIndex
CREATE INDEX "category_parentId_idx" ON "category"("parentId");

-- CreateIndex
CREATE INDEX "product_image_productId_idx" ON "product_image"("productId");

-- CreateIndex
CREATE INDEX "product_image_productId_type_idx" ON "product_image"("productId", "type");

-- CreateIndex
CREATE INDEX "product_image_productId_position_idx" ON "product_image"("productId", "position");

-- CreateIndex
CREATE INDEX "customer_tenantId_idx" ON "customer"("tenantId");

-- CreateIndex
CREATE INDEX "customer_tenantId_email_idx" ON "customer"("tenantId", "email");

-- CreateIndex
CREATE INDEX "customer_tenantId_phone_idx" ON "customer"("tenantId", "phone");

-- CreateIndex
CREATE INDEX "customer_tenantId_status_idx" ON "customer"("tenantId", "status");

-- CreateIndex
CREATE UNIQUE INDEX "customer_tenantId_email_key" ON "customer"("tenantId", "email");

-- CreateIndex
CREATE INDEX "cart_clientId_idx" ON "cart"("clientId");

-- CreateIndex
CREATE INDEX "cart_productId_idx" ON "cart"("productId");

-- CreateIndex
CREATE INDEX "Discount_tenantId_idx" ON "Discount"("tenantId");

-- CreateIndex
CREATE INDEX "Discount_tenantId_active_idx" ON "Discount"("tenantId", "active");

-- CreateIndex
CREATE INDEX "Discount_tenantId_startsAt_idx" ON "Discount"("tenantId", "startsAt");

-- CreateIndex
CREATE INDEX "Discount_tenantId_endsAt_idx" ON "Discount"("tenantId", "endsAt");

-- CreateIndex
CREATE INDEX "Discount_appliesTo_idx" ON "Discount"("appliesTo");

-- CreateIndex
CREATE UNIQUE INDEX "coupon_code_key" ON "coupon"("code");

-- CreateIndex
CREATE INDEX "coupon_code_idx" ON "coupon"("code");

-- CreateIndex
CREATE INDEX "coupon_tenantId_idx" ON "coupon"("tenantId");

-- CreateIndex
CREATE INDEX "coupon_discountId_idx" ON "coupon"("discountId");

-- CreateIndex
CREATE INDEX "coupon_status_idx" ON "coupon"("status");

-- CreateIndex
CREATE INDEX "coupon_expiresAt_idx" ON "coupon"("expiresAt");

-- CreateIndex
CREATE INDEX "tax_rule_tenantId_idx" ON "tax_rule"("tenantId");

-- CreateIndex
CREATE INDEX "tax_rule_tenantId_isDefault_idx" ON "tax_rule"("tenantId", "isDefault");

-- CreateIndex
CREATE INDEX "tax_rule_region_idx" ON "tax_rule"("region");

-- CreateIndex
CREATE INDEX "tax_rule_appliesTo_idx" ON "tax_rule"("appliesTo");

-- CreateIndex
CREATE UNIQUE INDEX "order_orderId_key" ON "order"("orderId");

-- CreateIndex
CREATE INDEX "order_tenantId_idx" ON "order"("tenantId");

-- CreateIndex
CREATE INDEX "order_tenantId_status_idx" ON "order"("tenantId", "status");

-- CreateIndex
CREATE INDEX "order_tenantId_paymentStatus_idx" ON "order"("tenantId", "paymentStatus");

-- CreateIndex
CREATE INDEX "order_tenantId_createdAt_idx" ON "order"("tenantId", "createdAt");

-- CreateIndex
CREATE INDEX "order_orderId_idx" ON "order"("orderId");

-- CreateIndex
CREATE INDEX "order_customerId_idx" ON "order"("customerId");

-- CreateIndex
CREATE INDEX "order_status_idx" ON "order"("status");

-- CreateIndex
CREATE INDEX "order_item_orderId_idx" ON "order_item"("orderId");

-- CreateIndex
CREATE INDEX "order_item_productId_idx" ON "order_item"("productId");

-- CreateIndex
CREATE UNIQUE INDEX "return_returnId_key" ON "return"("returnId");

-- CreateIndex
CREATE UNIQUE INDEX "return_refundId_key" ON "return"("refundId");

-- CreateIndex
CREATE INDEX "return_tenantId_idx" ON "return"("tenantId");

-- CreateIndex
CREATE INDEX "return_returnId_idx" ON "return"("returnId");

-- CreateIndex
CREATE INDEX "return_tenantId_status_idx" ON "return"("tenantId", "status");

-- CreateIndex
CREATE INDEX "return_orderId_idx" ON "return"("orderId");

-- CreateIndex
CREATE INDEX "return_orderItemId_idx" ON "return"("orderItemId");

-- CreateIndex
CREATE INDEX "return_requestedAt_idx" ON "return"("requestedAt");

-- CreateIndex
CREATE UNIQUE INDEX "refund_refundId_key" ON "refund"("refundId");

-- CreateIndex
CREATE INDEX "refund_tenantId_idx" ON "refund"("tenantId");

-- CreateIndex
CREATE INDEX "refund_tenantId_status_idx" ON "refund"("tenantId", "status");

-- CreateIndex
CREATE INDEX "refund_orderId_idx" ON "refund"("orderId");

-- CreateIndex
CREATE INDEX "refund_paymentId_idx" ON "refund"("paymentId");

-- CreateIndex
CREATE INDEX "refund_processedAt_idx" ON "refund"("processedAt");

-- CreateIndex
CREATE INDEX "sales_analytics_tenantId_idx" ON "sales_analytics"("tenantId");

-- CreateIndex
CREATE INDEX "sales_analytics_tenantId_date_idx" ON "sales_analytics"("tenantId", "date");

-- CreateIndex
CREATE INDEX "sales_analytics_tenantId_year_month_idx" ON "sales_analytics"("tenantId", "year", "month");

-- CreateIndex
CREATE INDEX "sales_analytics_date_idx" ON "sales_analytics"("date");

-- CreateIndex
CREATE INDEX "sales_analytics_year_month_idx" ON "sales_analytics"("year", "month");

-- CreateIndex
CREATE UNIQUE INDEX "sales_analytics_tenantId_date_key" ON "sales_analytics"("tenantId", "date");

-- CreateIndex
CREATE INDEX "notification_tenantId_idx" ON "notification"("tenantId");

-- CreateIndex
CREATE INDEX "notification_tenantId_type_idx" ON "notification"("tenantId", "type");

-- CreateIndex
CREATE INDEX "notification_tenantId_status_idx" ON "notification"("tenantId", "status");

-- CreateIndex
CREATE INDEX "notification_recipientId_idx" ON "notification"("recipientId");

-- CreateIndex
CREATE INDEX "audit_log_tenantId_idx" ON "audit_log"("tenantId");

-- CreateIndex
CREATE INDEX "audit_log_tenantId_userId_idx" ON "audit_log"("tenantId", "userId");

-- CreateIndex
CREATE INDEX "audit_log_tenantId_action_idx" ON "audit_log"("tenantId", "action");

-- CreateIndex
CREATE INDEX "audit_log_tenantId_resource_idx" ON "audit_log"("tenantId", "resource");

-- CreateIndex
CREATE INDEX "audit_log_tenantId_createdAt_idx" ON "audit_log"("tenantId", "createdAt");

-- CreateIndex
CREATE INDEX "audit_log_resourceId_idx" ON "audit_log"("resourceId");

-- CreateIndex
CREATE INDEX "audit_log_userId_idx" ON "audit_log"("userId");

-- CreateIndex
CREATE INDEX "audit_log_createdAt_idx" ON "audit_log"("createdAt");

-- CreateIndex
CREATE INDEX "tenant_settings_tenantId_idx" ON "tenant_settings"("tenantId");

-- CreateIndex
CREATE UNIQUE INDEX "tenant_settings_tenantId_key" ON "tenant_settings"("tenantId");

-- CreateIndex
CREATE UNIQUE INDEX "page_slug_key" ON "page"("slug");

-- CreateIndex
CREATE INDEX "page_tenantId_idx" ON "page"("tenantId");

-- CreateIndex
CREATE INDEX "page_tenantId_slug_idx" ON "page"("tenantId", "slug");

-- CreateIndex
CREATE INDEX "page_tenantId_status_idx" ON "page"("tenantId", "status");

-- CreateIndex
CREATE INDEX "page_tenantId_publishedAt_idx" ON "page"("tenantId", "publishedAt");

-- CreateIndex
CREATE INDEX "page_parentId_idx" ON "page"("parentId");

-- CreateIndex
CREATE INDEX "page_slug_idx" ON "page"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "page_tenantId_slug_key" ON "page"("tenantId", "slug");

-- CreateIndex
CREATE INDEX "section_pageId_idx" ON "section"("pageId");

-- CreateIndex
CREATE INDEX "section_pageId_position_idx" ON "section"("pageId", "position");

-- CreateIndex
CREATE INDEX "section_type_idx" ON "section"("type");

-- CreateIndex
CREATE INDEX "section_isVisible_idx" ON "section"("isVisible");

-- CreateIndex
CREATE INDEX "payment_gateway_tenantId_idx" ON "payment_gateway"("tenantId");

-- CreateIndex
CREATE INDEX "payment_gateway_tenantId_provider_idx" ON "payment_gateway"("tenantId", "provider");

-- CreateIndex
CREATE INDEX "payment_gateway_tenantId_isActive_idx" ON "payment_gateway"("tenantId", "isActive");

-- CreateIndex
CREATE INDEX "payment_gateway_tenantId_isDefault_idx" ON "payment_gateway"("tenantId", "isDefault");

-- CreateIndex
CREATE INDEX "payment_gateway_provider_idx" ON "payment_gateway"("provider");

-- CreateIndex
CREATE INDEX "payment_gateway_isActive_idx" ON "payment_gateway"("isActive");

-- CreateIndex
CREATE INDEX "review_tenantId_idx" ON "review"("tenantId");

-- CreateIndex
CREATE INDEX "review_productId_idx" ON "review"("productId");

-- CreateIndex
CREATE INDEX "review_customerId_idx" ON "review"("customerId");

-- CreateIndex
CREATE INDEX "review_tenantId_productId_status_idx" ON "review"("tenantId", "productId", "status");

-- CreateIndex
CREATE INDEX "review_rating_idx" ON "review"("rating");

-- CreateIndex
CREATE INDEX "review_status_idx" ON "review"("status");

-- CreateIndex
CREATE INDEX "review_isVerifiedPurchase_idx" ON "review"("isVerifiedPurchase");

-- CreateIndex
CREATE INDEX "review_publishedAt_idx" ON "review"("publishedAt");

-- CreateIndex
CREATE INDEX "review_deletedAt_idx" ON "review"("deletedAt");

-- CreateIndex
CREATE INDEX "marketing_pixel_tenantId_idx" ON "marketing_pixel"("tenantId");

-- CreateIndex
CREATE INDEX "marketing_pixel_tenantId_provider_idx" ON "marketing_pixel"("tenantId", "provider");

-- CreateIndex
CREATE INDEX "marketing_pixel_tenantId_isActive_idx" ON "marketing_pixel"("tenantId", "isActive");

-- CreateIndex
CREATE INDEX "marketing_pixel_provider_idx" ON "marketing_pixel"("provider");

-- CreateIndex
CREATE INDEX "marketing_pixel_pixelId_idx" ON "marketing_pixel"("pixelId");

-- CreateIndex
CREATE INDEX "marketing_pixel_isActive_idx" ON "marketing_pixel"("isActive");

-- CreateIndex
CREATE INDEX "marketing_pixel_deletedAt_idx" ON "marketing_pixel"("deletedAt");

-- CreateIndex
CREATE UNIQUE INDEX "marketing_pixel_tenantId_provider_pixelId_key" ON "marketing_pixel"("tenantId", "provider", "pixelId");

-- CreateIndex
CREATE INDEX "delivery_provider_tenantId_idx" ON "delivery_provider"("tenantId");

-- CreateIndex
CREATE INDEX "delivery_provider_tenantId_provider_idx" ON "delivery_provider"("tenantId", "provider");

-- CreateIndex
CREATE INDEX "delivery_provider_tenantId_isActive_idx" ON "delivery_provider"("tenantId", "isActive");

-- CreateIndex
CREATE INDEX "delivery_provider_tenantId_isDefault_idx" ON "delivery_provider"("tenantId", "isDefault");

-- CreateIndex
CREATE INDEX "delivery_provider_provider_idx" ON "delivery_provider"("provider");

-- CreateIndex
CREATE INDEX "delivery_provider_isActive_idx" ON "delivery_provider"("isActive");

-- CreateIndex
CREATE INDEX "delivery_provider_supportedAreas_idx" ON "delivery_provider"("supportedAreas");

-- CreateIndex
CREATE INDEX "delivery_provider_deletedAt_idx" ON "delivery_provider"("deletedAt");

-- CreateIndex
CREATE INDEX "delivery_zone_deliveryProviderId_idx" ON "delivery_zone"("deliveryProviderId");

-- CreateIndex
CREATE INDEX "delivery_zone_deliveryProviderId_isActive_idx" ON "delivery_zone"("deliveryProviderId", "isActive");

-- CreateIndex
CREATE INDEX "delivery_zone_areas_idx" ON "delivery_zone"("areas");

-- CreateIndex
CREATE INDEX "delivery_zone_code_idx" ON "delivery_zone"("code");

-- CreateIndex
CREATE UNIQUE INDEX "shipment_shipmentNumber_key" ON "shipment"("shipmentNumber");

-- CreateIndex
CREATE INDEX "shipment_tenantId_idx" ON "shipment"("tenantId");

-- CreateIndex
CREATE INDEX "shipment_orderId_idx" ON "shipment"("orderId");

-- CreateIndex
CREATE INDEX "shipment_deliveryProviderId_idx" ON "shipment"("deliveryProviderId");

-- CreateIndex
CREATE INDEX "shipment_shipmentNumber_idx" ON "shipment"("shipmentNumber");

-- CreateIndex
CREATE INDEX "shipment_providerTrackingId_idx" ON "shipment"("providerTrackingId");

-- CreateIndex
CREATE INDEX "shipment_status_idx" ON "shipment"("status");

-- CreateIndex
CREATE INDEX "shipment_tenantId_status_idx" ON "shipment"("tenantId", "status");

-- CreateIndex
CREATE INDEX "shipment_cashOnDelivery_idx" ON "shipment"("cashOnDelivery");

-- CreateIndex
CREATE INDEX "shipment_createdAt_idx" ON "shipment"("createdAt");

-- CreateIndex
CREATE INDEX "_ProductCategories_B_index" ON "_ProductCategories"("B");

-- CreateIndex
CREATE INDEX "business_profiles_email_idx" ON "business_profiles"("email");

-- CreateIndex
CREATE INDEX "business_profiles_phone_idx" ON "business_profiles"("phone");

-- CreateIndex
CREATE INDEX "business_profiles_country_idx" ON "business_profiles"("country");

-- CreateIndex
CREATE INDEX "features_code_idx" ON "features"("code");

-- CreateIndex
CREATE INDEX "plan_features_planId_idx" ON "plan_features"("planId");

-- CreateIndex
CREATE INDEX "plan_features_featureId_idx" ON "plan_features"("featureId");

-- CreateIndex
CREATE INDEX "plan_features_planId_featureId_idx" ON "plan_features"("planId", "featureId");

-- CreateIndex
CREATE UNIQUE INDEX "plan_features_planId_featureId_key" ON "plan_features"("planId", "featureId");

-- CreateIndex
CREATE INDEX "plans_tenantType_idx" ON "plans"("tenantType");

-- CreateIndex
CREATE INDEX "plans_code_idx" ON "plans"("code");

-- CreateIndex
CREATE INDEX "plans_createdAt_idx" ON "plans"("createdAt");

-- CreateIndex
CREATE INDEX "subscriptions_tenantId_idx" ON "subscriptions"("tenantId");

-- CreateIndex
CREATE INDEX "subscriptions_planId_idx" ON "subscriptions"("planId");

-- CreateIndex
CREATE INDEX "subscriptions_status_idx" ON "subscriptions"("status");

-- CreateIndex
CREATE INDEX "subscriptions_nextBillingDate_idx" ON "subscriptions"("nextBillingDate");

-- CreateIndex
CREATE INDEX "subscriptions_providerRef_idx" ON "subscriptions"("providerRef");

-- CreateIndex
CREATE INDEX "tenants_domain_idx" ON "tenants"("domain");

-- CreateIndex
CREATE INDEX "tenants_type_idx" ON "tenants"("type");

-- CreateIndex
CREATE INDEX "tenants_planId_idx" ON "tenants"("planId");

-- CreateIndex
CREATE INDEX "tenants_createdAt_idx" ON "tenants"("createdAt");

-- AddForeignKey
ALTER TABLE "plan_price" ADD CONSTRAINT "plan_price_planId_fkey" FOREIGN KEY ("planId") REFERENCES "plans"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "users" ADD CONSTRAINT "users_userProfileId_fkey" FOREIGN KEY ("userProfileId") REFERENCES "user_profile"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "permissions" ADD CONSTRAINT "permissions_moduleId_fkey" FOREIGN KEY ("moduleId") REFERENCES "modules"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "role_permissions" ADD CONSTRAINT "role_permissions_roleId_fkey" FOREIGN KEY ("roleId") REFERENCES "roles"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "role_permissions" ADD CONSTRAINT "role_permissions_permissionId_fkey" FOREIGN KEY ("permissionId") REFERENCES "permissions"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "roles" ADD CONSTRAINT "roles_userId_fkey" FOREIGN KEY ("userId") REFERENCES "users"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "attribute_group" ADD CONSTRAINT "attribute_group_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "tenants"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "attribute_option" ADD CONSTRAINT "attribute_option_attributeGroupId_fkey" FOREIGN KEY ("attributeGroupId") REFERENCES "attribute_group"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "product_attribute_option" ADD CONSTRAINT "product_attribute_option_productId_fkey" FOREIGN KEY ("productId") REFERENCES "product"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "product_attribute_option" ADD CONSTRAINT "product_attribute_option_attributeOptionId_fkey" FOREIGN KEY ("attributeOptionId") REFERENCES "attribute_option"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "product_attribute_group" ADD CONSTRAINT "product_attribute_group_productId_fkey" FOREIGN KEY ("productId") REFERENCES "product"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "product_attribute_group" ADD CONSTRAINT "product_attribute_group_groupId_fkey" FOREIGN KEY ("groupId") REFERENCES "attribute_group"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "product" ADD CONSTRAINT "product_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "tenants"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "category" ADD CONSTRAINT "category_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "category"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "product_image" ADD CONSTRAINT "product_image_productId_fkey" FOREIGN KEY ("productId") REFERENCES "product"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "cart" ADD CONSTRAINT "cart_productId_fkey" FOREIGN KEY ("productId") REFERENCES "product"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "coupon" ADD CONSTRAINT "coupon_discountId_fkey" FOREIGN KEY ("discountId") REFERENCES "Discount"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "order" ADD CONSTRAINT "order_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "tenants"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "order" ADD CONSTRAINT "order_customerId_fkey" FOREIGN KEY ("customerId") REFERENCES "customer"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "order" ADD CONSTRAINT "order_deliveryProviderId_fkey" FOREIGN KEY ("deliveryProviderId") REFERENCES "delivery_provider"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "order_item" ADD CONSTRAINT "order_item_orderId_fkey" FOREIGN KEY ("orderId") REFERENCES "order"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "order_item" ADD CONSTRAINT "order_item_productId_fkey" FOREIGN KEY ("productId") REFERENCES "product"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "return" ADD CONSTRAINT "return_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "tenants"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "return" ADD CONSTRAINT "return_orderId_fkey" FOREIGN KEY ("orderId") REFERENCES "order"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "return" ADD CONSTRAINT "return_orderItemId_fkey" FOREIGN KEY ("orderItemId") REFERENCES "order_item"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "return" ADD CONSTRAINT "return_refundId_fkey" FOREIGN KEY ("refundId") REFERENCES "refund"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "refund" ADD CONSTRAINT "refund_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "tenants"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "refund" ADD CONSTRAINT "refund_orderId_fkey" FOREIGN KEY ("orderId") REFERENCES "order"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "tenant_settings" ADD CONSTRAINT "tenant_settings_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "tenants"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "page" ADD CONSTRAINT "page_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "tenants"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "page" ADD CONSTRAINT "page_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "page"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "section" ADD CONSTRAINT "section_pageId_fkey" FOREIGN KEY ("pageId") REFERENCES "page"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "payment_gateway" ADD CONSTRAINT "payment_gateway_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "tenants"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review" ADD CONSTRAINT "review_productId_fkey" FOREIGN KEY ("productId") REFERENCES "product"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review" ADD CONSTRAINT "review_customerId_fkey" FOREIGN KEY ("customerId") REFERENCES "customer"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review" ADD CONSTRAINT "review_orderId_fkey" FOREIGN KEY ("orderId") REFERENCES "order"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "marketing_pixel" ADD CONSTRAINT "marketing_pixel_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "tenants"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "delivery_provider" ADD CONSTRAINT "delivery_provider_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "tenants"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "delivery_zone" ADD CONSTRAINT "delivery_zone_deliveryProviderId_fkey" FOREIGN KEY ("deliveryProviderId") REFERENCES "delivery_provider"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "shipment" ADD CONSTRAINT "shipment_orderId_fkey" FOREIGN KEY ("orderId") REFERENCES "order"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "shipment" ADD CONSTRAINT "shipment_deliveryProviderId_fkey" FOREIGN KEY ("deliveryProviderId") REFERENCES "delivery_provider"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ProductCategories" ADD CONSTRAINT "_ProductCategories_A_fkey" FOREIGN KEY ("A") REFERENCES "category"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ProductCategories" ADD CONSTRAINT "_ProductCategories_B_fkey" FOREIGN KEY ("B") REFERENCES "product"("id") ON DELETE CASCADE ON UPDATE CASCADE;
