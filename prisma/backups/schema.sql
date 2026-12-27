


SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;




ALTER SCHEMA "public" OWNER TO "postgres";


CREATE EXTENSION IF NOT EXISTS "pg_stat_statements" WITH SCHEMA "extensions";






CREATE EXTENSION IF NOT EXISTS "pgcrypto" WITH SCHEMA "extensions";






CREATE EXTENSION IF NOT EXISTS "supabase_vault" WITH SCHEMA "vault";






CREATE EXTENSION IF NOT EXISTS "unaccent" WITH SCHEMA "public";






CREATE EXTENSION IF NOT EXISTS "uuid-ossp" WITH SCHEMA "extensions";






CREATE TYPE "public"."AccountingEventKind" AS ENUM (
    'ORDER_CHARGE',
    'SUBSCRIPTION_CHARGE',
    'REFUND',
    'SELLER_TRANSFER',
    'TRANSFER_REVERSAL',
    'PAYOUT',
    'FEES',
    'DISPUTE',
    'OTHER',
    'DEBT_SETOFF',
    'DISPUTE_LOSS',
    'PAYOUT_FAILURE',
    'SUBSCRIPTION_REFUND'
);


ALTER TYPE "public"."AccountingEventKind" OWNER TO "postgres";


CREATE TYPE "public"."AccountingEventStatus" AS ENUM (
    'PENDING',
    'PLANNED',
    'WAITING',
    'POSTED',
    'RECONCILED',
    'SKIPPED',
    'NEEDS_REVIEW',
    'FAILED'
);


ALTER TYPE "public"."AccountingEventStatus" OWNER TO "postgres";


CREATE TYPE "public"."BlogCommentReportOutcome" AS ENUM (
    'HIDDEN',
    'DISMISSED'
);


ALTER TYPE "public"."BlogCommentReportOutcome" OWNER TO "postgres";


CREATE TYPE "public"."BlogCommentStatus" AS ENUM (
    'VISIBLE',
    'HIDDEN'
);


ALTER TYPE "public"."BlogCommentStatus" OWNER TO "postgres";


CREATE TYPE "public"."BlogMentionKind" AS ENUM (
    'PRODUCT',
    'STORE',
    'PROFESSIONAL',
    'CATEGORY',
    'COMARCA'
);


ALTER TYPE "public"."BlogMentionKind" OWNER TO "postgres";


CREATE TYPE "public"."BlogPostStatus" AS ENUM (
    'DRAFT',
    'PUBLISHED',
    'ARCHIVED'
);


ALTER TYPE "public"."BlogPostStatus" OWNER TO "postgres";


CREATE TYPE "public"."BlogSite" AS ENUM (
    'CATMERCAT',
    'SERVEIS'
);


ALTER TYPE "public"."BlogSite" OWNER TO "postgres";


CREATE TYPE "public"."BookFormat" AS ENUM (
    'PAPERBACK',
    'HARDCOVER',
    'EBOOK'
);


ALTER TYPE "public"."BookFormat" OWNER TO "postgres";


CREATE TYPE "public"."CancellationCause" AS ENUM (
    'BUYER',
    'UNSERVED'
);


ALTER TYPE "public"."CancellationCause" OWNER TO "postgres";


CREATE TYPE "public"."ChatSide" AS ENUM (
    'USER',
    'SELLER'
);


ALTER TYPE "public"."ChatSide" OWNER TO "postgres";


CREATE TYPE "public"."ConsentType" AS ENUM (
    'PRIVACY_NOTICE',
    'EBOOK_IMMEDIATE_EXECUTION',
    'BUYER_TERMS',
    'SELLER_TERMS',
    'HANDOVER_RECEIVED',
    'TRADER_SELF_CERTIFICATION',
    'MARKETING_EMAIL'
);


ALTER TYPE "public"."ConsentType" OWNER TO "postgres";


CREATE TYPE "public"."ContactReason" AS ENUM (
    'GENERAL',
    'LOGISTICS',
    'RETURNS',
    'CAREERS',
    'PRESS',
    'SELLER_SUPPORT',
    'GIFT_CARDS',
    'OTHER'
);


ALTER TYPE "public"."ContactReason" OWNER TO "postgres";


CREATE TYPE "public"."ConversationReportOutcome" AS ENUM (
    'CLOSED',
    'DISMISSED'
);


ALTER TYPE "public"."ConversationReportOutcome" OWNER TO "postgres";


CREATE TYPE "public"."DsaNoticeStatus" AS ENUM (
    'RECEIVED',
    'UNDER_REVIEW',
    'ACTIONED',
    'REJECTED'
);


ALTER TYPE "public"."DsaNoticeStatus" OWNER TO "postgres";


CREATE TYPE "public"."DsaPriority" AS ENUM (
    'NORMAL',
    'PRODUCT_SAFETY',
    'AUTHORITY_ORDER'
);


ALTER TYPE "public"."DsaPriority" OWNER TO "postgres";


CREATE TYPE "public"."DsaTargetType" AS ENUM (
    'PRODUCT',
    'SELLER',
    'REVIEW'
);


ALTER TYPE "public"."DsaTargetType" OWNER TO "postgres";


CREATE TYPE "public"."ExperienceRedemptionStatus" AS ENUM (
    'ISSUED',
    'REDEEMED',
    'REFUNDED'
);


ALTER TYPE "public"."ExperienceRedemptionStatus" OWNER TO "postgres";


CREATE TYPE "public"."FreeShippingHandler" AS ENUM (
    'SELLER',
    'PLATFORM'
);


ALTER TYPE "public"."FreeShippingHandler" OWNER TO "postgres";


CREATE TYPE "public"."FulfillmentStatus" AS ENUM (
    'UNFULFILLED',
    'SHIPPED',
    'DELIVERED',
    'CANCELLED'
);


ALTER TYPE "public"."FulfillmentStatus" OWNER TO "postgres";


CREATE TYPE "public"."InstagramPrivateReplyStatus" AS ENUM (
    'PENDING',
    'SENT',
    'FAILED',
    'UNKNOWN'
);


ALTER TYPE "public"."InstagramPrivateReplyStatus" OWNER TO "postgres";


CREATE TYPE "public"."InstagramReplyBatchStatus" AS ENUM (
    'QUEUED',
    'DONE',
    'CANCELLED'
);


ALTER TYPE "public"."InstagramReplyBatchStatus" OWNER TO "postgres";


CREATE TYPE "public"."InvoiceRecipientStatus" AS ENUM (
    'PENDING',
    'FULFILLED',
    'EXPIRED',
    'REJECTED'
);


ALTER TYPE "public"."InvoiceRecipientStatus" OWNER TO "postgres";


CREATE TYPE "public"."InvoiceRequestStatus" AS ENUM (
    'PENDING',
    'PARTIAL',
    'FULFILLED',
    'EXPIRED'
);


ALTER TYPE "public"."InvoiceRequestStatus" OWNER TO "postgres";


CREATE TYPE "public"."LifetimeFreeSource" AS ENUM (
    'LAUNCH',
    'ADMIN'
);


ALTER TYPE "public"."LifetimeFreeSource" OWNER TO "postgres";


CREATE TYPE "public"."MessageCampaignStatus" AS ENUM (
    'DRAFT',
    'SCHEDULED',
    'SENDING',
    'SENT',
    'CANCELED',
    'FAILED'
);


ALTER TYPE "public"."MessageCampaignStatus" OWNER TO "postgres";


CREATE TYPE "public"."MessageRecipientStatus" AS ENUM (
    'PENDING',
    'SENT',
    'FAILED'
);


ALTER TYPE "public"."MessageRecipientStatus" OWNER TO "postgres";


CREATE TYPE "public"."ModerationMeasure" AS ENUM (
    'REMOVE_LISTING',
    'RESTRICT',
    'SUSPEND',
    'TERMINATE',
    'REVIEW_REMOVAL'
);


ALTER TYPE "public"."ModerationMeasure" OWNER TO "postgres";


CREATE TYPE "public"."NotificationType" AS ENUM (
    'ORDER_CONFIRMED',
    'ORDER_SHIPPED',
    'ORDER_DELIVERED',
    'ORDER_CANCELLED',
    'ORDER_REFUNDED',
    'SELLER_NEW_ORDER',
    'SELLER_ORDER_REFUNDED',
    'SELLER_LABEL_READY',
    'SELLER_STATUS_CHANGED',
    'SELLER_PRODUCT_MODERATED',
    'SELLER_LOW_STOCK',
    'SELLER_NEW_REVIEW',
    'SELLER_COMMISSION_INVOICE',
    'SELLER_CATEGORY_POLICY_CHANGED',
    'SELLER_SHIPMENT_DELAYED',
    'ADMIN_NEW_USER',
    'ADMIN_NEW_SELLER',
    'ADMIN_NEW_ORDER',
    'ADMIN_NEW_PRODUCT',
    'ADMIN_NEW_SHIPPING_METHOD',
    'ADMIN_REFUND',
    'ADMIN_ACCOUNT_DELETED',
    'ADMIN_SELLER_DELETION_REQUESTED',
    'ADMIN_INVOICE_FAILED',
    'ADMIN_CONTACT_MESSAGE',
    'BUYER_RETURN_REQUESTED',
    'SELLER_RETURN_REQUESTED',
    'ADMIN_RETURN_REQUESTED',
    'ADMIN_RETURN_RECEIVED',
    'ADMIN_PRODUCT_FLAGGED',
    'SELLER_REVIEW_REMOVED',
    'BUYER_REVIEW_REMOVED',
    'DSA_NOTICE_ACK',
    'ADMIN_DSA_NOTICE',
    'ADMIN_DSA_PRIORITY',
    'BUYER_EXPERIENCE_READY',
    'DSA_NOTICE_DECISION',
    'SELLER_CUSTOM_SHIPMENT',
    'BUYER_RETURN_REJECTED',
    'SELLER_COMMISSION_CREDIT_NOTE',
    'SELLER_UNSERVED_WARNING',
    'SELLER_SLICE_CANCELLED',
    'SELLER_UNSERVED_FEE_INVOICE',
    'ORDER_PREPARED',
    'SELLER_STRIPE_SETUP_REQUIRED',
    'ADMIN_SHIPMENT_PREPARED',
    'SELLER_SHIPPING_COST_INVOICE',
    'SELLER_SUBSCRIPTION_STARTED',
    'SELLER_SUBSCRIPTION_TRIAL_ENDING',
    'SELLER_SUBSCRIPTION_PAYMENT_FAILED',
    'SELLER_SUBSCRIPTION_ENDED',
    'SELLER_SUBSCRIPTION_INVOICE',
    'SELLER_LIFETIME_FREE_GRANTED',
    'SELLER_SUBSCRIPTION_REQUIRED',
    'SELLER_PENDING_SHIPMENTS',
    'SELLER_OUT_OF_STOCK_REMINDER',
    'ADMIN_SHIPPING_COMMENT',
    'ADMIN_PAYMENT_DISPUTE',
    'ADMIN_FRAUD_WARNING',
    'SELLER_PAYMENT_DISPUTE',
    'ADMIN_PAYOUT_RELEASE_FAILED',
    'BUYER_REVIEW_REQUEST',
    'BUYER_DIGITAL_READY',
    'SELLER_DRAFT_PRODUCTS_REMINDER',
    'SELLER_DELIVERY_PROOF_REJECTED',
    'ORDER_READY_FOR_PICKUP',
    'SELLER_SUBSCRIPTION_CREDIT_NOTE',
    'SELLER_BROKEN_LINK',
    'ADMIN_PHYSICAL_SHOP_ACTIVATED',
    'SELLER_PHYSICAL_SHOP_REMOVED',
    'SUPPORTER_SUBSCRIPTION_STARTED',
    'SUPPORTER_SUBSCRIPTION_PAYMENT_FAILED',
    'SUPPORTER_SUBSCRIPTION_RECEIPT',
    'ADMIN_SERVICE_REQUEST_PENDING',
    'SERVICE_REQUEST_PUBLISHED',
    'SERVICE_REQUEST_REJECTED',
    'CHAT_UNREAD',
    'SELLER_CHAT_UNREAD',
    'CHAT_CLOSED',
    'CHAT_REPORT_DISMISSED',
    'ADMIN_CHAT_REPORTED',
    'ADMIN_BLOG_COMMENT',
    'ADMIN_BLOG_COMMENT_REPORTED',
    'BLOG_COMMENT_HIDDEN',
    'BLOG_COMMENT_REPORT_DECIDED',
    'ADMIN_SUBSCRIPTION_STARTED',
    'ADMIN_SUPPORTER_SUBSCRIPTION_STARTED',
    'SELLER_SUBSCRIPTION_REMINDER'
);


ALTER TYPE "public"."NotificationType" OWNER TO "postgres";


CREATE TYPE "public"."OrderStatus" AS ENUM (
    'PENDING',
    'PAID',
    'SHIPPED',
    'DELIVERED',
    'CANCELLED'
);


ALTER TYPE "public"."OrderStatus" OWNER TO "postgres";


CREATE TYPE "public"."PaymentDisputeKind" AS ENUM (
    'DISPUTE',
    'FRAUD_WARNING'
);


ALTER TYPE "public"."PaymentDisputeKind" OWNER TO "postgres";


CREATE TYPE "public"."PaymentMethodType" AS ENUM (
    'CARD',
    'BIZUM',
    'SEPA_DEBIT',
    'OTHER'
);


ALTER TYPE "public"."PaymentMethodType" OWNER TO "postgres";


CREATE TYPE "public"."PaymentProviderType" AS ENUM (
    'MOCK',
    'STRIPE'
);


ALTER TYPE "public"."PaymentProviderType" OWNER TO "postgres";


CREATE TYPE "public"."PaymentStatus" AS ENUM (
    'REQUIRES_ACTION',
    'PENDING',
    'SUCCEEDED',
    'FAILED',
    'REFUNDED',
    'PROCESSING'
);


ALTER TYPE "public"."PaymentStatus" OWNER TO "postgres";


CREATE TYPE "public"."PhysicalShopGeoSource" AS ENUM (
    'GEOCODER',
    'MANUAL'
);


ALTER TYPE "public"."PhysicalShopGeoSource" OWNER TO "postgres";


CREATE TYPE "public"."PhysicalShopKind" AS ENUM (
    'SHOP',
    'PROFESSIONAL'
);


ALTER TYPE "public"."PhysicalShopKind" OWNER TO "postgres";


CREATE TYPE "public"."PhysicalShopStatus" AS ENUM (
    'DRAFT',
    'ACTIVE',
    'REMOVED'
);


ALTER TYPE "public"."PhysicalShopStatus" OWNER TO "postgres";


CREATE TYPE "public"."PlatformInvoiceConcept" AS ENUM (
    'COMMISSION',
    'SHIPPING',
    'COMMISSION_RECTIFY',
    'SHIPPING_RECTIFY',
    'UNSERVED_FEE',
    'SHIPPING_RECHARGE',
    'SUBSCRIPTION',
    'SUBSCRIPTION_RECTIFY'
);


ALTER TYPE "public"."PlatformInvoiceConcept" OWNER TO "postgres";


CREATE TYPE "public"."PlatformInvoiceStatus" AS ENUM (
    'DRAFT',
    'ISSUED',
    'FAILED'
);


ALTER TYPE "public"."PlatformInvoiceStatus" OWNER TO "postgres";


CREATE TYPE "public"."ProductCondition" AS ENUM (
    'NEW',
    'USED',
    'REFURBISHED'
);


ALTER TYPE "public"."ProductCondition" OWNER TO "postgres";


CREATE TYPE "public"."ProductOrigin" AS ENUM (
    'FET_A_CATALUNYA',
    'MARCA_CATALANA',
    'DISTRIBUIT'
);


ALTER TYPE "public"."ProductOrigin" OWNER TO "postgres";


CREATE TYPE "public"."ProductStatus" AS ENUM (
    'DRAFT',
    'ACTIVE',
    'OUT_OF_STOCK',
    'REMOVED'
);


ALTER TYPE "public"."ProductStatus" OWNER TO "postgres";


CREATE TYPE "public"."RectificationMode" AS ENUM (
    'SUBSTITUTION',
    'CREDIT'
);


ALTER TYPE "public"."RectificationMode" OWNER TO "postgres";


CREATE TYPE "public"."RectificationStatus" AS ENUM (
    'PENDING',
    'FULFILLED',
    'EXPIRED'
);


ALTER TYPE "public"."RectificationStatus" OWNER TO "postgres";


CREATE TYPE "public"."RefundExecutor" AS ENUM (
    'SELLER',
    'PLATFORM_SUBSIDIARY',
    'BUYER_CANCEL',
    'UNSERVED_AUTO'
);


ALTER TYPE "public"."RefundExecutor" OWNER TO "postgres";


CREATE TYPE "public"."RefundKind" AS ENUM (
    'PRODUCTS',
    'SHIPMENT',
    'ORDER_SHIPPING'
);


ALTER TYPE "public"."RefundKind" OWNER TO "postgres";


CREATE TYPE "public"."RefundStatus" AS ENUM (
    'PENDING',
    'SUCCEEDED',
    'FAILED'
);


ALTER TYPE "public"."RefundStatus" OWNER TO "postgres";


CREATE TYPE "public"."ReturnStatus" AS ENUM (
    'REQUESTED',
    'RECEIVED',
    'REFUNDED',
    'REJECTED'
);


ALTER TYPE "public"."ReturnStatus" OWNER TO "postgres";


CREATE TYPE "public"."ReviewModerationStatus" AS ENUM (
    'PUBLISHED',
    'REMOVED'
);


ALTER TYPE "public"."ReviewModerationStatus" OWNER TO "postgres";


CREATE TYPE "public"."Role" AS ENUM (
    'BUYER',
    'SELLER',
    'ADMIN'
);


ALTER TYPE "public"."Role" OWNER TO "postgres";


CREATE TYPE "public"."SaleInvoiceKind" AS ENUM (
    'SALE',
    'RECTIFICATION'
);


ALTER TYPE "public"."SaleInvoiceKind" OWNER TO "postgres";


CREATE TYPE "public"."SaleInvoiceStatus" AS ENUM (
    'PENDING_PDF',
    'ISSUED',
    'RECTIFIED',
    'FAILED'
);


ALTER TYPE "public"."SaleInvoiceStatus" OWNER TO "postgres";


CREATE TYPE "public"."SaleInvoiceType" AS ENUM (
    'SIMPLIFIED',
    'FULL'
);


ALTER TYPE "public"."SaleInvoiceType" OWNER TO "postgres";


CREATE TYPE "public"."SellerDebtKind" AS ENUM (
    'UNSERVED_STRIPE_FEE',
    'FREE_SHIPPING_COST',
    'CHARGEBACK'
);


ALTER TYPE "public"."SellerDebtKind" OWNER TO "postgres";


CREATE TYPE "public"."SellerDeliveryScope" AS ENUM (
    'EVERYWHERE',
    'COMARQUES',
    'NONE'
);


ALTER TYPE "public"."SellerDeliveryScope" OWNER TO "postgres";


CREATE TYPE "public"."SellerInternationalScope" AS ENUM (
    'NONE',
    'WORLDWIDE',
    'COUNTRIES'
);


ALTER TYPE "public"."SellerInternationalScope" OWNER TO "postgres";


CREATE TYPE "public"."SellerOffering" AS ENUM (
    'PRODUCTS',
    'SHOP',
    'SERVICES'
);


ALTER TYPE "public"."SellerOffering" OWNER TO "postgres";


CREATE TYPE "public"."SellerSaleMode" AS ENUM (
    'MARKETPLACE',
    'SHOWCASE'
);


ALTER TYPE "public"."SellerSaleMode" OWNER TO "postgres";


CREATE TYPE "public"."SellerShippingMethodKind" AS ENUM (
    'OWN',
    'COLD',
    'FREE',
    'PICKUP'
);


ALTER TYPE "public"."SellerShippingMethodKind" OWNER TO "postgres";


CREATE TYPE "public"."SellerStatus" AS ENUM (
    'PENDING',
    'APPROVED',
    'REJECTED',
    'SUSPENDED'
);


ALTER TYPE "public"."SellerStatus" OWNER TO "postgres";


CREATE TYPE "public"."SellerSubscriptionPlan" AS ENUM (
    'MONTHLY',
    'YEARLY'
);


ALTER TYPE "public"."SellerSubscriptionPlan" OWNER TO "postgres";


CREATE TYPE "public"."SellerSubscriptionStatus" AS ENUM (
    'NONE',
    'TRIALING',
    'ACTIVE',
    'PAST_DUE',
    'CANCELED',
    'UNPAID',
    'INCOMPLETE'
);


ALTER TYPE "public"."SellerSubscriptionStatus" OWNER TO "postgres";


CREATE TYPE "public"."ServiceRequestStatus" AS ENUM (
    'PENDING',
    'OPEN',
    'CLOSED',
    'REMOVED'
);


ALTER TYPE "public"."ServiceRequestStatus" OWNER TO "postgres";


CREATE TYPE "public"."ServicesConversionKind" AS ENUM (
    'MEMBER_SIGNUP',
    'SERVICE_REQUEST',
    'CONVERSATION'
);


ALTER TYPE "public"."ServicesConversionKind" OWNER TO "postgres";


CREATE TYPE "public"."ShippingRateBasis" AS ENUM (
    'FLAT',
    'WEIGHT',
    'ORDER_AMOUNT'
);


ALTER TYPE "public"."ShippingRateBasis" OWNER TO "postgres";


CREATE TYPE "public"."StoreEventType" AS ENUM (
    'VIEW',
    'LINK_CLICK',
    'PRODUCT_VIEW',
    'PURCHASE_CLICK'
);


ALTER TYPE "public"."StoreEventType" OWNER TO "postgres";


CREATE TYPE "public"."StoreLinkKind" AS ENUM (
    'WEBSITE',
    'INSTAGRAM',
    'FACEBOOK',
    'TIKTOK',
    'YOUTUBE',
    'PINTEREST',
    'X',
    'LINKEDIN',
    'WHATSAPP',
    'EMAIL',
    'PHONE'
);


ALTER TYPE "public"."StoreLinkKind" OWNER TO "postgres";


CREATE TYPE "public"."StoreTrafficSource" AS ENUM (
    'INTERNAL',
    'SEARCH',
    'SOCIAL',
    'OTHER',
    'DIRECT'
);


ALTER TYPE "public"."StoreTrafficSource" OWNER TO "postgres";


CREATE TYPE "public"."SubscriptionPaymentStatus" AS ENUM (
    'PAID',
    'FAILED'
);


ALTER TYPE "public"."SubscriptionPaymentStatus" OWNER TO "postgres";


CREATE TYPE "public"."VatRegime" AS ENUM (
    'GENERAL',
    'EQUIVALENCE_SURCHARGE',
    'FRANCHISE',
    'AGRICULTURE',
    'NONE_ESTABLISHED'
);


ALTER TYPE "public"."VatRegime" OWNER TO "postgres";

SET default_tablespace = '';

SET default_table_access_method = "heap";


CREATE TABLE IF NOT EXISTS "public"."AccountingEvent" (
    "id" "text" NOT NULL,
    "key" "text" NOT NULL,
    "kind" "public"."AccountingEventKind" NOT NULL,
    "status" "public"."AccountingEventStatus" DEFAULT 'PENDING'::"public"."AccountingEventStatus" NOT NULL,
    "stripeBalanceTxId" "text",
    "stripeType" "text",
    "stripeSourceId" "text",
    "amount" numeric(12,2) NOT NULL,
    "fee" numeric(12,2) DEFAULT 0 NOT NULL,
    "occurredAt" timestamp(3) without time zone NOT NULL,
    "orderId" "text",
    "sellerId" "text",
    "payoutReleaseId" "text",
    "refundId" "text",
    "subscriptionPaymentId" "text",
    "disputeId" "text",
    "plan" "jsonb",
    "holdedMovementId" "text",
    "movementBalance" numeric(12,2),
    "holdedEntries" "jsonb",
    "reason" "text",
    "lastError" "text",
    "attempts" integer DEFAULT 0 NOT NULL,
    "claimedAt" timestamp(3) without time zone,
    "postedAt" timestamp(3) without time zone,
    "reconciledAt" timestamp(3) without time zone,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE "public"."AccountingEvent" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."Address" (
    "id" "text" NOT NULL,
    "userId" "text" NOT NULL,
    "recipient" "text" NOT NULL,
    "street" "text" NOT NULL,
    "city" "text" NOT NULL,
    "postalCode" "text" NOT NULL,
    "province" "text" NOT NULL,
    "country" "text" DEFAULT 'ES'::"text" NOT NULL,
    "phone" "text",
    "isDefault" boolean DEFAULT false NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE "public"."Address" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."BillingMandate" (
    "id" "text" NOT NULL,
    "sellerId" "text" NOT NULL,
    "documentVersion" "text" NOT NULL,
    "documentText" "text" NOT NULL,
    "signedAt" timestamp(3) without time zone NOT NULL,
    "signerUserId" "text" NOT NULL,
    "signerName" "text" NOT NULL,
    "signerIp" "text",
    "acceptanceMethod" "text" DEFAULT 'PLATFORM_CLICK'::"text" NOT NULL,
    "revokedAt" timestamp(3) without time zone,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE "public"."BillingMandate" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."BlogComment" (
    "id" "text" NOT NULL,
    "postId" "text" NOT NULL,
    "authorId" "text" NOT NULL,
    "body" "text" NOT NULL,
    "status" "public"."BlogCommentStatus" DEFAULT 'VISIBLE'::"public"."BlogCommentStatus" NOT NULL,
    "hiddenAt" timestamp(3) without time zone,
    "hiddenReason" "text",
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE "public"."BlogComment" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."BlogCommentReport" (
    "id" "text" NOT NULL,
    "commentId" "text" NOT NULL,
    "reporterId" "text" NOT NULL,
    "reason" "text" NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "resolvedAt" timestamp(3) without time zone,
    "outcome" "public"."BlogCommentReportOutcome"
);


ALTER TABLE "public"."BlogCommentReport" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."BlogPost" (
    "id" "text" NOT NULL,
    "site" "public"."BlogSite" DEFAULT 'CATMERCAT'::"public"."BlogSite" NOT NULL,
    "slug" "text" NOT NULL,
    "title" "text" NOT NULL,
    "description" "text" NOT NULL,
    "body" "text" NOT NULL,
    "keyword" "text",
    "keywords" "text"[] DEFAULT ARRAY[]::"text"[],
    "categoryId" "text",
    "comarcaCodes" "text"[] DEFAULT ARRAY[]::"text"[],
    "status" "public"."BlogPostStatus" DEFAULT 'DRAFT'::"public"."BlogPostStatus" NOT NULL,
    "publishedAt" timestamp(3) without time zone,
    "authorId" "text",
    "reviewedAt" timestamp(3) without time zone,
    "linkedinUrl" "text",
    "commentsOpen" boolean DEFAULT true NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE "public"."BlogPost" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."BlogPostMention" (
    "id" "text" NOT NULL,
    "postId" "text" NOT NULL,
    "kind" "public"."BlogMentionKind" NOT NULL,
    "productId" "text",
    "sellerId" "text",
    "shopId" "text",
    "categoryId" "text",
    "comarcaCode" "text"
);


ALTER TABLE "public"."BlogPostMention" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."BlogSlugHistory" (
    "id" "text" NOT NULL,
    "slug" "text" NOT NULL,
    "postId" "text" NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE "public"."BlogSlugHistory" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."CartItem" (
    "id" "text" NOT NULL,
    "userId" "text",
    "sessionId" "text",
    "productId" "text" NOT NULL,
    "quantity" integer DEFAULT 1 NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "savedForLater" boolean DEFAULT false NOT NULL,
    "variantId" "text",
    "personalization" "text",
    "personalizationImages" "jsonb" DEFAULT '[]'::"jsonb" NOT NULL
);


ALTER TABLE "public"."CartItem" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."Category" (
    "id" "text" NOT NULL,
    "parentId" "text",
    "nameCa" "text" NOT NULL,
    "nameEs" "text" NOT NULL,
    "nameEn" "text" NOT NULL,
    "slug" "text" NOT NULL,
    "iconName" "text",
    "imageUrl" "text",
    "sortOrder" integer DEFAULT 0 NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "sendcloudEnabled" boolean DEFAULT true NOT NULL,
    "ageRestricted" boolean DEFAULT false NOT NULL,
    "withdrawalExcludedDefault" boolean DEFAULT false NOT NULL,
    "isExperience" boolean DEFAULT false NOT NULL,
    "introCa" "text",
    "introEn" "text",
    "introEs" "text",
    "metaDescriptionCa" "text",
    "metaDescriptionEn" "text",
    "metaDescriptionEs" "text",
    "metaTitleCa" "text",
    "metaTitleEn" "text",
    "metaTitleEs" "text",
    "isApparel" boolean DEFAULT false NOT NULL
);


ALTER TABLE "public"."Category" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."CategorySlugHistory" (
    "id" "text" NOT NULL,
    "slug" "text" NOT NULL,
    "categoryId" "text" NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE "public"."CategorySlugHistory" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."ConsentRecord" (
    "id" "text" NOT NULL,
    "userId" "text" NOT NULL,
    "type" "public"."ConsentType" NOT NULL,
    "granted" boolean NOT NULL,
    "textShown" "text" NOT NULL,
    "locale" "text" NOT NULL,
    "ip" "text",
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE "public"."ConsentRecord" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."ContactMessage" (
    "id" "text" NOT NULL,
    "reason" "public"."ContactReason" NOT NULL,
    "name" "text" NOT NULL,
    "email" "text" NOT NULL,
    "subject" "text" NOT NULL,
    "body" "text" NOT NULL,
    "locale" "text" DEFAULT 'ca'::"text" NOT NULL,
    "userId" "text",
    "handled" boolean DEFAULT false NOT NULL,
    "handledAt" timestamp(3) without time zone,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE "public"."ContactMessage" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."Conversation" (
    "id" "text" NOT NULL,
    "key" "text" NOT NULL,
    "userId" "text" NOT NULL,
    "sellerId" "text" NOT NULL,
    "shopId" "text",
    "requestId" "text",
    "requestTitle" "text",
    "startedBy" "public"."ChatSide" NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "lastMessageAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "lastMessageText" "text" DEFAULT ''::"text" NOT NULL,
    "lastMessageSide" "public"."ChatSide" NOT NULL,
    "userUnreadSince" timestamp(3) without time zone,
    "sellerUnreadSince" timestamp(3) without time zone,
    "userNotifiedAt" timestamp(3) without time zone,
    "sellerNotifiedAt" timestamp(3) without time zone,
    "blockedAt" timestamp(3) without time zone,
    "blockedBy" "public"."ChatSide",
    "closedAt" timestamp(3) without time zone,
    "closedReason" "text"
);


ALTER TABLE "public"."Conversation" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."ConversationMessage" (
    "id" "text" NOT NULL,
    "conversationId" "text" NOT NULL,
    "side" "public"."ChatSide" NOT NULL,
    "body" "text" NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE "public"."ConversationMessage" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."ConversationReport" (
    "id" "text" NOT NULL,
    "conversationId" "text" NOT NULL,
    "side" "public"."ChatSide" NOT NULL,
    "reason" "text" NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "resolvedAt" timestamp(3) without time zone,
    "outcome" "public"."ConversationReportOutcome"
);


ALTER TABLE "public"."ConversationReport" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."DigitalDownload" (
    "id" "text" NOT NULL,
    "orderItemId" "text" NOT NULL,
    "userId" "text",
    "publicId" "text" NOT NULL,
    "fileName" "text" NOT NULL,
    "ip" "text",
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE "public"."DigitalDownload" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."DsaNotice" (
    "id" "text" NOT NULL,
    "targetType" "public"."DsaTargetType" NOT NULL,
    "targetId" "text" NOT NULL,
    "targetUrl" "text" NOT NULL,
    "reporterName" "text",
    "reporterEmail" "text",
    "reporterUserId" "text",
    "motivation" "text" NOT NULL,
    "category" "text" NOT NULL,
    "goodFaith" boolean DEFAULT false NOT NULL,
    "status" "public"."DsaNoticeStatus" DEFAULT 'RECEIVED'::"public"."DsaNoticeStatus" NOT NULL,
    "priority" "public"."DsaPriority" DEFAULT 'NORMAL'::"public"."DsaPriority" NOT NULL,
    "decision" "text",
    "statementOfReasons" "text",
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "resolvedAt" timestamp(3) without time zone,
    "reporterLocale" "text",
    "targetImageUrl" "text"
);


ALTER TABLE "public"."DsaNotice" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."ExperienceRedemption" (
    "id" "text" NOT NULL,
    "code" "text" NOT NULL,
    "orderId" "text" NOT NULL,
    "orderItemId" "text" NOT NULL,
    "productId" "text",
    "sellerId" "text" NOT NULL,
    "buyerId" "text" NOT NULL,
    "unitIndex" integer NOT NULL,
    "status" "public"."ExperienceRedemptionStatus" DEFAULT 'ISSUED'::"public"."ExperienceRedemptionStatus" NOT NULL,
    "redeemedAt" timestamp(3) without time zone,
    "redeemedNote" "text",
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE "public"."ExperienceRedemption" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."InstagramConversationPeer" (
    "igUserId" "text" NOT NULL,
    "lastActivityAt" timestamp(3) without time zone NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE "public"."InstagramConversationPeer" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."InstagramInboxSync" (
    "id" "text" NOT NULL,
    "syncedThrough" timestamp(3) without time zone,
    "syncedAt" timestamp(3) without time zone,
    "lockedAt" timestamp(3) without time zone,
    "resumeAfter" "text",
    "resumeNewest" timestamp(3) without time zone,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE "public"."InstagramInboxSync" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."InstagramPrivateReply" (
    "id" "text" NOT NULL,
    "mediaId" "text" NOT NULL,
    "igUserId" "text" NOT NULL,
    "username" "text",
    "commentId" "text" NOT NULL,
    "status" "public"."InstagramPrivateReplyStatus" DEFAULT 'PENDING'::"public"."InstagramPrivateReplyStatus" NOT NULL,
    "errorCode" "text",
    "igMessageId" "text",
    "batchId" "text",
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "sentAt" timestamp(3) without time zone
);


ALTER TABLE "public"."InstagramPrivateReply" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."InstagramReplyBatch" (
    "id" "text" NOT NULL,
    "mediaId" "text" NOT NULL,
    "permalink" "text",
    "text" "text" NOT NULL,
    "createdById" "text",
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "finishedAt" timestamp(3) without time zone,
    "sent" integer DEFAULT 0 NOT NULL,
    "failed" integer DEFAULT 0 NOT NULL,
    "status" "public"."InstagramReplyBatchStatus" DEFAULT 'QUEUED'::"public"."InstagramReplyBatchStatus" NOT NULL,
    "pausedUntil" timestamp(3) without time zone,
    "lockedAt" timestamp(3) without time zone,
    "throttleCount" integer DEFAULT 0 NOT NULL,
    "lastThrottleAt" timestamp(3) without time zone,
    "lastThrottleCode" "text",
    "lastThrottleDetail" "text",
    "skipMessaged" boolean DEFAULT false NOT NULL,
    "skipConversations" boolean DEFAULT false NOT NULL,
    "skipMembers" boolean DEFAULT false NOT NULL,
    "skipped" integer DEFAULT 0 NOT NULL
);


ALTER TABLE "public"."InstagramReplyBatch" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."InvoiceDocument" (
    "id" "text" NOT NULL,
    "invoiceRecipientId" "text" NOT NULL,
    "cloudinaryPublicId" "text" NOT NULL,
    "pdfUrl" "text" NOT NULL,
    "invoiceNumber" "text" NOT NULL,
    "issueDate" timestamp(3) without time zone NOT NULL,
    "uploadedByUserId" "text" NOT NULL,
    "uploadedAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE "public"."InvoiceDocument" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."InvoiceRecipient" (
    "id" "text" NOT NULL,
    "invoiceRequestId" "text" NOT NULL,
    "sellerId" "text" NOT NULL,
    "status" "public"."InvoiceRecipientStatus" DEFAULT 'PENDING'::"public"."InvoiceRecipientStatus" NOT NULL,
    "notifiedAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "fulfilledAt" timestamp(3) without time zone
);


ALTER TABLE "public"."InvoiceRecipient" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."InvoiceRequest" (
    "id" "text" NOT NULL,
    "orderId" "text" NOT NULL,
    "buyerId" "text" NOT NULL,
    "taxProfileSnapshot" "jsonb" NOT NULL,
    "status" "public"."InvoiceRequestStatus" DEFAULT 'PENDING'::"public"."InvoiceRequestStatus" NOT NULL,
    "requestedAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "expiresAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE "public"."InvoiceRequest" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."MessageCampaign" (
    "id" "text" NOT NULL,
    "subject" "text" NOT NULL,
    "body" "text" NOT NULL,
    "audience" "jsonb" NOT NULL,
    "status" "public"."MessageCampaignStatus" DEFAULT 'DRAFT'::"public"."MessageCampaignStatus" NOT NULL,
    "scheduledAt" timestamp(3) without time zone,
    "startedAt" timestamp(3) without time zone,
    "sentAt" timestamp(3) without time zone,
    "estimatedCount" integer DEFAULT 0 NOT NULL,
    "sentCount" integer DEFAULT 0 NOT NULL,
    "failedCount" integer DEFAULT 0 NOT NULL,
    "lastError" "text",
    "createdById" "text",
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE "public"."MessageCampaign" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."MessageCampaignRecipient" (
    "id" "text" NOT NULL,
    "campaignId" "text" NOT NULL,
    "userId" "text",
    "email" "text" NOT NULL,
    "locale" "text" DEFAULT 'ca'::"text" NOT NULL,
    "status" "public"."MessageRecipientStatus" DEFAULT 'PENDING'::"public"."MessageRecipientStatus" NOT NULL,
    "sentAt" timestamp(3) without time zone,
    "error" "text",
    "subscriberId" "text",
    "unsubscribeToken" "text"
);


ALTER TABLE "public"."MessageCampaignRecipient" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."ModerationAction" (
    "id" "text" NOT NULL,
    "measure" "public"."ModerationMeasure" NOT NULL,
    "sellerId" "text",
    "productId" "text",
    "reviewId" "text",
    "statementOfReasons" "text" NOT NULL,
    "actorId" "text",
    "appealStatus" "text",
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE "public"."ModerationAction" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."NewsletterSubscriber" (
    "id" "text" NOT NULL,
    "email" "text" NOT NULL,
    "locale" "text" DEFAULT 'ca'::"text" NOT NULL,
    "source" "text" DEFAULT 'FOOTER'::"text" NOT NULL,
    "token" "text" NOT NULL,
    "textShown" "text" NOT NULL,
    "ip" "text",
    "confirmedAt" timestamp(3) without time zone,
    "unsubscribedAt" timestamp(3) without time zone,
    "confirmationSentAt" timestamp(3) without time zone,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE "public"."NewsletterSubscriber" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."Notification" (
    "id" "text" NOT NULL,
    "userId" "text" NOT NULL,
    "type" "public"."NotificationType" NOT NULL,
    "payload" "jsonb" DEFAULT '{}'::"jsonb" NOT NULL,
    "readAt" timestamp(3) without time zone,
    "emailedAt" timestamp(3) without time zone,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE "public"."Notification" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."NotificationPreference" (
    "id" "text" NOT NULL,
    "userId" "text" NOT NULL,
    "type" "public"."NotificationType" NOT NULL,
    "inApp" boolean DEFAULT true NOT NULL,
    "email" boolean DEFAULT true NOT NULL,
    "whatsapp" boolean DEFAULT false NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE "public"."NotificationPreference" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."Order" (
    "id" "text" NOT NULL,
    "orderNumber" "text" NOT NULL,
    "buyerId" "text" NOT NULL,
    "status" "public"."OrderStatus" DEFAULT 'PENDING'::"public"."OrderStatus" NOT NULL,
    "subtotal" numeric(10,2) NOT NULL,
    "shippingTotal" numeric(10,2) DEFAULT 0 NOT NULL,
    "grandTotal" numeric(10,2) NOT NULL,
    "currency" "text" DEFAULT 'EUR'::"text" NOT NULL,
    "shippingAddress" "jsonb" NOT NULL,
    "stripePaymentIntentId" "text",
    "paidAt" timestamp(3) without time zone,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "shippingMarginDelta" numeric(10,2) DEFAULT 0 NOT NULL,
    "shippingRealCost" numeric(10,2) DEFAULT 0 NOT NULL,
    "shippingService" "text" DEFAULT 'standard'::"text" NOT NULL,
    "shippingVatBreakdown" "jsonb" DEFAULT '{}'::"jsonb" NOT NULL,
    "vatBreakdown" "jsonb" DEFAULT '[]'::"jsonb" NOT NULL,
    "ebookConsentAt" timestamp(3) without time zone,
    "confirmationEmailedAt" timestamp(3) without time zone,
    "fulfillmentStartedAt" timestamp(3) without time zone,
    "deliveryNote" "text"
);


ALTER TABLE "public"."Order" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."OrderItem" (
    "id" "text" NOT NULL,
    "orderId" "text" NOT NULL,
    "productId" "text",
    "sellerId" "text" NOT NULL,
    "productTitle" "text" NOT NULL,
    "productImageUrl" "text",
    "unitPrice" numeric(10,2) NOT NULL,
    "quantity" integer NOT NULL,
    "lineTotal" numeric(10,2) NOT NULL,
    "platformFee" numeric(10,2) DEFAULT 0 NOT NULL,
    "sellerEarnings" numeric(10,2) DEFAULT 0 NOT NULL,
    "stripeTransferId" "text",
    "fulfillmentStatus" "public"."FulfillmentStatus" DEFAULT 'UNFULFILLED'::"public"."FulfillmentStatus" NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "shipmentId" "text",
    "variantId" "text",
    "variantLabel" "text",
    "baseAmount" numeric(10,2) DEFAULT 0 NOT NULL,
    "vatAmount" numeric(10,2) DEFAULT 0 NOT NULL,
    "vatRate" numeric(5,2) DEFAULT 21 NOT NULL,
    "refundedEarnings" numeric(10,2) DEFAULT 0 NOT NULL,
    "reviewRequestedAt" timestamp(3) without time zone,
    "digitalFiles" "jsonb",
    "isDigital" boolean DEFAULT false NOT NULL,
    "personalization" "text",
    "personalizationImages" "jsonb" DEFAULT '[]'::"jsonb" NOT NULL
);


ALTER TABLE "public"."OrderItem" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."Payment" (
    "id" "text" NOT NULL,
    "orderId" "text" NOT NULL,
    "provider" "public"."PaymentProviderType" NOT NULL,
    "method" "public"."PaymentMethodType",
    "status" "public"."PaymentStatus" DEFAULT 'PENDING'::"public"."PaymentStatus" NOT NULL,
    "amount" numeric(10,2) NOT NULL,
    "currency" "text" DEFAULT 'EUR'::"text" NOT NULL,
    "stripePaymentIntentId" "text",
    "stripeChargeId" "text",
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "stripeBalanceTxId" "text",
    "stripeFeeAmount" numeric(10,2)
);


ALTER TABLE "public"."Payment" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."PaymentDispute" (
    "id" "text" NOT NULL,
    "kind" "public"."PaymentDisputeKind" NOT NULL,
    "stripeObjectId" "text" NOT NULL,
    "orderId" "text",
    "stripeChargeId" "text",
    "stripePaymentIntentId" "text",
    "amount" numeric(10,2) NOT NULL,
    "currency" "text" DEFAULT 'EUR'::"text" NOT NULL,
    "reason" "text" NOT NULL,
    "status" "text" NOT NULL,
    "evidenceDueBy" timestamp(3) without time zone,
    "closedAt" timestamp(3) without time zone,
    "closedByUserId" "text",
    "lossBooked" numeric(10,2),
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE "public"."PaymentDispute" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."PayoutRelease" (
    "id" "text" NOT NULL,
    "unitKey" "text" NOT NULL,
    "orderId" "text" NOT NULL,
    "sellerId" "text" NOT NULL,
    "shipmentId" "text",
    "grossAmount" numeric(10,2) NOT NULL,
    "debtDeducted" numeric(10,2) DEFAULT 0 NOT NULL,
    "netAmount" numeric(10,2) NOT NULL,
    "debtBreakdown" "jsonb",
    "stripeTransferId" "text",
    "releasedAt" timestamp(3) without time zone,
    "source" "text" NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE "public"."PayoutRelease" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."PhysicalShop" (
    "id" "text" NOT NULL,
    "sellerId" "text" NOT NULL,
    "slug" "text" NOT NULL,
    "name" "text" NOT NULL,
    "status" "public"."PhysicalShopStatus" DEFAULT 'DRAFT'::"public"."PhysicalShopStatus" NOT NULL,
    "sellsOwnProducts" boolean DEFAULT false,
    "street" "text" NOT NULL,
    "postalCode" "text" NOT NULL,
    "city" "text" NOT NULL,
    "province" "text",
    "country" "text" DEFAULT 'ES'::"text" NOT NULL,
    "municipalityCode" "text",
    "comarcaCode" "text",
    "latitude" double precision,
    "longitude" double precision,
    "geocodedLatitude" double precision,
    "geocodedLongitude" double precision,
    "geoSource" "public"."PhysicalShopGeoSource",
    "geoConfirmedAt" timestamp(3) without time zone,
    "openingHours" "jsonb",
    "hoursNote" "text",
    "phone" "text",
    "website" "text",
    "instagram" "text",
    "descriptionCa" "text",
    "descriptionEs" "text",
    "descriptionEn" "text",
    "departmentIds" "text"[] DEFAULT ARRAY[]::"text"[],
    "imageUrls" "text"[] DEFAULT ARRAY[]::"text"[],
    "activatedAt" timestamp(3) without time zone,
    "removedAt" timestamp(3) without time zone,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "closures" "jsonb" DEFAULT '[]'::"jsonb" NOT NULL,
    "sellsCatalanProducts" boolean DEFAULT false NOT NULL,
    "email" "text",
    "kind" "public"."PhysicalShopKind" DEFAULT 'SHOP'::"public"."PhysicalShopKind" NOT NULL,
    "servesAtHome" boolean DEFAULT false NOT NULL,
    "servesAtPremises" boolean DEFAULT false NOT NULL,
    "servesOnline" boolean DEFAULT false NOT NULL,
    "serviceRadiusKm" integer,
    "specialty" "text",
    "trade" "text",
    "tradeOther" "text",
    "tags" "text"[] DEFAULT ARRAY[]::"text"[] NOT NULL,
    "logoUrl" "text",
    "servesAllCatalonia" boolean DEFAULT false NOT NULL
);


ALTER TABLE "public"."PhysicalShop" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."PlatformInvoice" (
    "id" "text" NOT NULL,
    "concept" "public"."PlatformInvoiceConcept" NOT NULL,
    "status" "public"."PlatformInvoiceStatus" DEFAULT 'DRAFT'::"public"."PlatformInvoiceStatus" NOT NULL,
    "sellerId" "text",
    "buyerId" "text",
    "orderId" "text",
    "period" "text",
    "baseAmount" numeric(10,2) NOT NULL,
    "vatRate" numeric(5,2) DEFAULT 21.00 NOT NULL,
    "vatAmount" numeric(10,2) NOT NULL,
    "totalAmount" numeric(10,2) NOT NULL,
    "holdedInvoiceId" "text",
    "holdedInvoiceNum" "text",
    "holdedSeries" "text",
    "pdfUrl" "text",
    "rectifiesId" "text",
    "lastError" "text",
    "attemptedAt" timestamp(3) without time zone,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "sourceOrderId" "text",
    "orderKey" "text",
    "pdfPublicId" "text",
    "buyerEmailedAt" timestamp(3) without time zone,
    "returnRequestId" "text",
    "invoicedUnits" "jsonb"
);


ALTER TABLE "public"."PlatformInvoice" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."Product" (
    "id" "text" NOT NULL,
    "sellerId" "text" NOT NULL,
    "categoryId" "text" NOT NULL,
    "titleCa" "text" NOT NULL,
    "titleEs" "text" NOT NULL,
    "titleEn" "text" NOT NULL,
    "slug" "text" NOT NULL,
    "descriptionCa" "text" NOT NULL,
    "descriptionEs" "text" NOT NULL,
    "descriptionEn" "text" NOT NULL,
    "brand" "text",
    "basePrice" numeric(10,2) NOT NULL,
    "originalPrice" numeric(10,2),
    "vatRate" numeric(5,2) DEFAULT 21.0 NOT NULL,
    "totalPrice" numeric(10,2) NOT NULL,
    "currency" "text" DEFAULT 'EUR'::"text" NOT NULL,
    "stock" integer DEFAULT 0 NOT NULL,
    "condition" "public"."ProductCondition" DEFAULT 'NEW'::"public"."ProductCondition" NOT NULL,
    "status" "public"."ProductStatus" DEFAULT 'DRAFT'::"public"."ProductStatus" NOT NULL,
    "attributes" "jsonb" DEFAULT '{}'::"jsonb" NOT NULL,
    "ratingAvg" double precision DEFAULT 0 NOT NULL,
    "ratingCount" integer DEFAULT 0 NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "heightCm" double precision DEFAULT 10,
    "lengthCm" double precision DEFAULT 20,
    "weightGrams" integer DEFAULT 500,
    "widthCm" double precision DEFAULT 15,
    "origin" "public"."ProductOrigin",
    "originVerifiedAt" timestamp(3) without time zone,
    "unlimitedStock" boolean DEFAULT false NOT NULL,
    "netContentUnit" "text",
    "netContentValue" numeric(10,3),
    "salesCount" integer DEFAULT 0 NOT NULL,
    "withdrawalEligible" boolean DEFAULT true NOT NULL,
    "age18Plus" boolean DEFAULT false NOT NULL,
    "bookFixedPrice" numeric(10,2),
    "euResponsibleContact" "text",
    "euResponsibleName" "text",
    "foodInfo" "jsonb",
    "manufacturerAddress" "text",
    "manufacturerName" "text",
    "safetyWarningsEs" "text",
    "digitalDownloadUrl" "text",
    "isDigital" boolean DEFAULT false NOT NULL,
    "experienceMessageCa" "text",
    "experienceMessageEn" "text",
    "experienceMessageEs" "text",
    "experienceVoucherUrl" "text",
    "isExperience" boolean DEFAULT false NOT NULL,
    "variantsShareShipping" boolean DEFAULT true NOT NULL,
    "variantsShareNetContent" boolean DEFAULT true NOT NULL,
    "bookAuthors" "text",
    "bookFormat" "public"."BookFormat",
    "bookLanguage" "text",
    "bookPages" integer,
    "bookPublishedOn" "date",
    "bookPublisher" "text",
    "digitalFiles" "jsonb" DEFAULT '[]'::"jsonb" NOT NULL,
    "isbn" "text",
    "leadTimeDays" integer,
    "personalizable" boolean DEFAULT false NOT NULL,
    "personalizationRequired" boolean DEFAULT true NOT NULL,
    "personalizationPromptCa" "text",
    "personalizationPromptEs" "text",
    "personalizationPromptEn" "text",
    "personalizationMaxLength" integer DEFAULT 200 NOT NULL,
    "personalizationNoteEnabled" boolean DEFAULT true NOT NULL,
    "personalizationImageMax" integer DEFAULT 0 NOT NULL,
    "personalizationImageRequired" boolean DEFAULT false NOT NULL,
    "shippingGroupId" "text",
    "externalUrl" "text",
    "priceFrom" boolean DEFAULT false NOT NULL,
    "externalUrlBrokenAt" timestamp(3) without time zone,
    "externalUrlCheckedAt" timestamp(3) without time zone,
    "externalUrlFailures" integer DEFAULT 0 NOT NULL,
    "tags" "text"[] DEFAULT ARRAY[]::"text"[],
    "storePosition" integer,
    "priceOnRequest" boolean DEFAULT false NOT NULL
);


ALTER TABLE "public"."Product" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."ProductImage" (
    "id" "text" NOT NULL,
    "productId" "text" NOT NULL,
    "url" "text" NOT NULL,
    "alt" "text" NOT NULL,
    "sortOrder" integer DEFAULT 0 NOT NULL,
    "aiGenerated" boolean DEFAULT false NOT NULL
);


ALTER TABLE "public"."ProductImage" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."ProductSlugHistory" (
    "id" "text" NOT NULL,
    "slug" "text" NOT NULL,
    "productId" "text" NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE "public"."ProductSlugHistory" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."ProductVariant" (
    "id" "text" NOT NULL,
    "productId" "text" NOT NULL,
    "labelCa" "text" NOT NULL,
    "labelEs" "text" NOT NULL,
    "labelEn" "text" NOT NULL,
    "basePrice" numeric(10,2) NOT NULL,
    "totalPrice" numeric(10,2) NOT NULL,
    "originalPrice" numeric(10,2),
    "stock" integer DEFAULT 0 NOT NULL,
    "weightGrams" integer DEFAULT 500,
    "lengthCm" double precision DEFAULT 20,
    "widthCm" double precision DEFAULT 15,
    "heightCm" double precision DEFAULT 10,
    "imageUrl" "text",
    "sortOrder" integer DEFAULT 0 NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "netContentUnit" "text",
    "netContentValue" numeric(10,3),
    "unlimitedStock" boolean DEFAULT false NOT NULL,
    "bookFixedPrice" numeric(10,2),
    "bookFormat" "public"."BookFormat",
    "digitalFiles" "jsonb" DEFAULT '[]'::"jsonb" NOT NULL,
    "isDigital" boolean DEFAULT false NOT NULL,
    "isbn" "text",
    "leadTimeDays" integer,
    "colorCa" "text",
    "colorEs" "text",
    "colorEn" "text",
    "colorHex" "text",
    "sizeCa" "text",
    "sizeEs" "text",
    "sizeEn" "text"
);


ALTER TABLE "public"."ProductVariant" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."RectificationRequest" (
    "id" "text" NOT NULL,
    "invoiceRecipientId" "text" NOT NULL,
    "status" "public"."RectificationStatus" DEFAULT 'PENDING'::"public"."RectificationStatus" NOT NULL,
    "reason" "text",
    "notifiedAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "expiresAt" timestamp(3) without time zone NOT NULL,
    "fulfilledAt" timestamp(3) without time zone,
    "cloudinaryPublicId" "text",
    "pdfUrl" "text",
    "invoiceNumber" "text",
    "issueDate" timestamp(3) without time zone,
    "uploadedByUserId" "text",
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE "public"."RectificationRequest" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."Refund" (
    "id" "text" NOT NULL,
    "paymentId" "text" NOT NULL,
    "orderItemId" "text",
    "amount" numeric(10,2) NOT NULL,
    "reason" "text",
    "status" "public"."RefundStatus" DEFAULT 'PENDING'::"public"."RefundStatus" NOT NULL,
    "stripeRefundId" "text",
    "stripeTransferReversalId" "text",
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "kind" "public"."RefundKind",
    "returnRequestId" "text",
    "sellerAmount" numeric(10,2),
    "sellerId" "text",
    "shipmentId" "text"
);


ALTER TABLE "public"."Refund" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."ReturnItem" (
    "id" "text" NOT NULL,
    "returnRequestId" "text" NOT NULL,
    "orderItemId" "text" NOT NULL,
    "quantity" integer NOT NULL
);


ALTER TABLE "public"."ReturnItem" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."ReturnRequest" (
    "id" "text" NOT NULL,
    "orderId" "text" NOT NULL,
    "sellerId" "text" NOT NULL,
    "buyerId" "text" NOT NULL,
    "status" "public"."ReturnStatus" DEFAULT 'REQUESTED'::"public"."ReturnStatus" NOT NULL,
    "reason" "text",
    "refundAmount" numeric(10,2),
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "receivedAt" timestamp(3) without time zone,
    "refundedAt" timestamp(3) without time zone,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "refundExecutedBy" "public"."RefundExecutor",
    "shipmentProofAt" timestamp(3) without time zone,
    "shipmentProofUrl" "text",
    "rejectedAt" timestamp(3) without time zone,
    "rejectionReason" "text",
    "cancellationCause" "public"."CancellationCause"
);


ALTER TABLE "public"."ReturnRequest" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."Review" (
    "id" "text" NOT NULL,
    "productId" "text" NOT NULL,
    "userId" "text" NOT NULL,
    "rating" integer NOT NULL,
    "title" "text" NOT NULL,
    "body" "text" NOT NULL,
    "verifiedPurchase" boolean DEFAULT false NOT NULL,
    "helpfulCount" integer DEFAULT 0 NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "moderationStatus" "public"."ReviewModerationStatus" DEFAULT 'PUBLISHED'::"public"."ReviewModerationStatus" NOT NULL,
    "orderId" "text",
    "removalReason" "text",
    "removedAt" timestamp(3) without time zone
);


ALTER TABLE "public"."Review" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."SearchQuery" (
    "id" "text" NOT NULL,
    "query" "text" NOT NULL,
    "queryNormalized" "text" NOT NULL,
    "locale" "text" NOT NULL,
    "resultCount" integer NOT NULL,
    "userId" "text",
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "sellersEstimated" boolean DEFAULT false NOT NULL,
    "shownSellerIds" "text"[] DEFAULT ARRAY[]::"text"[]
);


ALTER TABLE "public"."SearchQuery" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."SellerDebt" (
    "id" "text" NOT NULL,
    "sellerId" "text" NOT NULL,
    "kind" "public"."SellerDebtKind" NOT NULL,
    "amount" numeric(10,2) NOT NULL,
    "settledAmount" numeric(10,2) DEFAULT 0 NOT NULL,
    "settledAt" timestamp(3) without time zone,
    "orderId" "text",
    "shipmentId" "text",
    "platformInvoiceId" "text",
    "note" "text",
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE "public"."SellerDebt" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."SellerProfile" (
    "id" "text" NOT NULL,
    "userId" "text" NOT NULL,
    "storeName" "text" NOT NULL,
    "slug" "text" NOT NULL,
    "bioCa" "text",
    "bioEs" "text",
    "bioEn" "text",
    "logoUrl" "text",
    "region" "text",
    "status" "public"."SellerStatus" DEFAULT 'PENDING'::"public"."SellerStatus" NOT NULL,
    "rejectionReason" "text",
    "commissionRate" numeric(5,2) DEFAULT 10.0 NOT NULL,
    "stripeAccountId" "text",
    "stripeChargesEnabled" boolean DEFAULT false NOT NULL,
    "stripePayoutsEnabled" boolean DEFAULT false NOT NULL,
    "stripeDetailsSubmitted" boolean DEFAULT false NOT NULL,
    "stripeOnboardingComplete" boolean DEFAULT false NOT NULL,
    "approvedAt" timestamp(3) without time zone,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "originCity" "text",
    "originCountry" "text" DEFAULT 'ES'::"text" NOT NULL,
    "originPostalCode" "text",
    "originProvince" "text",
    "originStreet" "text",
    "fiscalAddressLine1" "text",
    "fiscalAddressLine2" "text",
    "fiscalCity" "text",
    "fiscalCountry" "text" DEFAULT 'ES'::"text" NOT NULL,
    "fiscalPostalCode" "text",
    "fiscalProvince" "text",
    "fiscalResidenceCountry" "text" DEFAULT 'ES'::"text" NOT NULL,
    "holdedContactId" "text",
    "legalName" "text",
    "payoutIban" "text",
    "taxId" "text",
    "vatExemptionLegalBasis" "text",
    "vatRegime" "public"."VatRegime" DEFAULT 'GENERAL'::"public"."VatRegime" NOT NULL,
    "phone" "text",
    "fiscalEmail" "text",
    "saleInvoiceNextNumber" integer DEFAULT 1 NOT NULL,
    "saleInvoiceSeriesPrefix" "text",
    "rgseaa" "text",
    "sellerTermsAcceptedAt" timestamp(3) without time zone,
    "sellerTermsVersion" "text",
    "vacationFrom" timestamp(3) without time zone,
    "vacationUntil" timestamp(3) without time zone,
    "ownShippingOnly" boolean DEFAULT false NOT NULL,
    "shipStandardEnabled" boolean DEFAULT true NOT NULL,
    "shipInpostEnabled" boolean DEFAULT false NOT NULL,
    "shipCorreosEnabled" boolean DEFAULT false NOT NULL,
    "shippingConfiguredAt" timestamp(3) without time zone,
    "stripeCustomerId" "text",
    "lifetimeFree" boolean DEFAULT false NOT NULL,
    "lifetimeFreeAt" timestamp(3) without time zone,
    "lifetimeFreeSource" "public"."LifetimeFreeSource",
    "subscriptionStatus" "public"."SellerSubscriptionStatus" DEFAULT 'NONE'::"public"."SellerSubscriptionStatus" NOT NULL,
    "subscriptionPlan" "public"."SellerSubscriptionPlan",
    "stripeSubscriptionId" "text",
    "subscriptionPriceNet" numeric(10,2),
    "subscriptionTrialEndsAt" timestamp(3) without time zone,
    "subscriptionCurrentPeriodEnd" timestamp(3) without time zone,
    "subscriptionCancelAtPeriodEnd" boolean DEFAULT false NOT NULL,
    "subscriptionCanceledAt" timestamp(3) without time zone,
    "subscriptionEndedAt" timestamp(3) without time zone,
    "subscriptionTrialUsedAt" timestamp(3) without time zone,
    "traderCertificationVersion" "text",
    "traderCertifiedAt" timestamp(3) without time zone,
    "holdedCreditorAccount" integer,
    "bannerUrl" "text",
    "primaryPurchaseLink" "public"."StoreLinkKind",
    "deliveryComarques" "text"[] DEFAULT ARRAY[]::"text"[],
    "deliveryScope" "public"."SellerDeliveryScope",
    "internationalCountries" "text"[] DEFAULT ARRAY[]::"text"[],
    "internationalScope" "public"."SellerInternationalScope",
    "saleMode" "public"."SellerSaleMode" DEFAULT 'SHOWCASE'::"public"."SellerSaleMode" NOT NULL,
    "verifiedAt" timestamp(3) without time zone,
    "offerings" "public"."SellerOffering"[] DEFAULT ARRAY[]::"public"."SellerOffering"[] NOT NULL,
    "subscriptionReminderAt" timestamp(3) without time zone
);


ALTER TABLE "public"."SellerProfile" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."SellerSaleInvoice" (
    "id" "text" NOT NULL,
    "orderId" "text" NOT NULL,
    "sellerId" "text" NOT NULL,
    "buyerId" "text" NOT NULL,
    "kind" "public"."SaleInvoiceKind" DEFAULT 'SALE'::"public"."SaleInvoiceKind" NOT NULL,
    "type" "public"."SaleInvoiceType" DEFAULT 'SIMPLIFIED'::"public"."SaleInvoiceType" NOT NULL,
    "status" "public"."SaleInvoiceStatus" DEFAULT 'PENDING_PDF'::"public"."SaleInvoiceStatus" NOT NULL,
    "series" "text" NOT NULL,
    "number" integer NOT NULL,
    "invoiceNumber" "text" NOT NULL,
    "issueDate" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "issuerSnapshot" "jsonb" NOT NULL,
    "recipientSnapshot" "jsonb",
    "lineItems" "jsonb" NOT NULL,
    "baseAmount" numeric(10,2) NOT NULL,
    "vatBreakdown" "jsonb" NOT NULL,
    "vatAmount" numeric(10,2) NOT NULL,
    "totalAmount" numeric(10,2) NOT NULL,
    "legalMention" "text" NOT NULL,
    "pdfPublicId" "text",
    "pdfUrl" "text",
    "rectifiesId" "text",
    "lastError" "text",
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "saleIdempotencyKey" "text",
    "buyerEmailedAt" timestamp(3) without time zone,
    "deliveryClaimedAt" timestamp(3) without time zone,
    "rectificationMode" "public"."RectificationMode",
    "rectifyIdempotencyKey" "text",
    "returnRequestId" "text"
);


ALTER TABLE "public"."SellerSaleInvoice" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."SellerShippingComment" (
    "id" "text" NOT NULL,
    "sellerId" "text" NOT NULL,
    "authorId" "text",
    "authorRole" "public"."Role" NOT NULL,
    "body" "text" NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE "public"."SellerShippingComment" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."SellerShippingGroup" (
    "id" "text" NOT NULL,
    "sellerId" "text" NOT NULL,
    "name" "text" NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE "public"."SellerShippingGroup" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."SellerShippingMethod" (
    "id" "text" NOT NULL,
    "sellerId" "text" NOT NULL,
    "nameCa" "text" NOT NULL,
    "nameEs" "text" NOT NULL,
    "nameEn" "text" NOT NULL,
    "price" numeric(10,2) NOT NULL,
    "currency" "text" DEFAULT 'EUR'::"text" NOT NULL,
    "leadTimeDays" "text",
    "active" boolean DEFAULT true NOT NULL,
    "sortOrder" integer DEFAULT 0 NOT NULL,
    "minWeightGrams" integer,
    "maxWeightGrams" integer,
    "minOrderAmount" numeric(10,2),
    "maxOrderAmount" numeric(10,2),
    "maxLengthCm" integer,
    "maxWidthCm" integer,
    "maxHeightCm" integer,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "kind" "public"."SellerShippingMethodKind" DEFAULT 'OWN'::"public"."SellerShippingMethodKind" NOT NULL,
    "freeHandledBy" "public"."FreeShippingHandler",
    "deliveryComarques" "text"[] DEFAULT ARRAY[]::"text"[],
    "freeExcludedGroupIds" "text"[] DEFAULT ARRAY[]::"text"[],
    "rateBasis" "public"."ShippingRateBasis" DEFAULT 'FLAT'::"public"."ShippingRateBasis" NOT NULL,
    "pickupCity" "text",
    "pickupHours" "text",
    "pickupPostalCode" "text",
    "pickupStreet" "text"
);


ALTER TABLE "public"."SellerShippingMethod" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."SellerShippingRate" (
    "id" "text" NOT NULL,
    "methodId" "text" NOT NULL,
    "groupId" "text",
    "upToGrams" integer,
    "upToAmount" numeric(10,2),
    "price" numeric(10,2) NOT NULL
);


ALTER TABLE "public"."SellerShippingRate" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."SellerStoreEvent" (
    "id" "text" NOT NULL,
    "sellerId" "text" NOT NULL,
    "type" "public"."StoreEventType" NOT NULL,
    "linkKind" "public"."StoreLinkKind",
    "source" "public"."StoreTrafficSource" NOT NULL,
    "locale" "text" NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "productId" "text"
);


ALTER TABLE "public"."SellerStoreEvent" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."SellerStoreLink" (
    "id" "text" NOT NULL,
    "sellerId" "text" NOT NULL,
    "kind" "public"."StoreLinkKind" NOT NULL,
    "url" "text" NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "brokenAt" timestamp(3) without time zone,
    "checkedAt" timestamp(3) without time zone,
    "failures" integer DEFAULT 0 NOT NULL
);


ALTER TABLE "public"."SellerStoreLink" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."SellerSubscriptionPayment" (
    "id" "text" NOT NULL,
    "sellerId" "text",
    "stripeInvoiceId" "text" NOT NULL,
    "stripeSubscriptionId" "text",
    "plan" "public"."SellerSubscriptionPlan",
    "status" "public"."SubscriptionPaymentStatus" NOT NULL,
    "amountNet" numeric(10,2) NOT NULL,
    "amountVat" numeric(10,2) NOT NULL,
    "amountTotal" numeric(10,2) NOT NULL,
    "currency" "text" DEFAULT 'EUR'::"text" NOT NULL,
    "periodStart" timestamp(3) without time zone,
    "periodEnd" timestamp(3) without time zone,
    "paidAt" timestamp(3) without time zone,
    "hostedInvoiceUrl" "text",
    "invoicePdfUrl" "text",
    "platformInvoiceId" "text",
    "lastError" "text",
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "refundedAt" timestamp(3) without time zone,
    "receiptSentAt" timestamp(3) without time zone,
    "supporterUserId" "text"
);


ALTER TABLE "public"."SellerSubscriptionPayment" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."ServiceRequest" (
    "id" "text" NOT NULL,
    "authorId" "text" NOT NULL,
    "title" "text" NOT NULL,
    "description" "text" NOT NULL,
    "trade" "text",
    "tradeOther" "text",
    "country" "text" DEFAULT 'ES'::"text" NOT NULL,
    "postalCode" "text" DEFAULT ''::"text" NOT NULL,
    "city" "text" NOT NULL,
    "comarcaCode" "text",
    "municipalityCode" "text",
    "latitude" double precision,
    "longitude" double precision,
    "phone" "text",
    "locale" "text" DEFAULT 'ca'::"text" NOT NULL,
    "status" "public"."ServiceRequestStatus" DEFAULT 'PENDING'::"public"."ServiceRequestStatus" NOT NULL,
    "expiresAt" timestamp(3) without time zone NOT NULL,
    "closedAt" timestamp(3) without time zone,
    "removedAt" timestamp(3) without time zone,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "publishedAt" timestamp(3) without time zone,
    "reviewedAt" timestamp(3) without time zone,
    "reviewNote" "text"
);


ALTER TABLE "public"."ServiceRequest" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."ServiceRequestContact" (
    "id" "text" NOT NULL,
    "requestId" "text" NOT NULL,
    "sellerId" "text" NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE "public"."ServiceRequestContact" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."ServicesConversion" (
    "day" "date" NOT NULL,
    "kind" "public"."ServicesConversionKind" NOT NULL,
    "source" "text" NOT NULL,
    "locale" "text" NOT NULL,
    "count" integer DEFAULT 0 NOT NULL
);


ALTER TABLE "public"."ServicesConversion" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."SessionBridgeToken" (
    "id" "text" NOT NULL,
    "tokenHash" "text" NOT NULL,
    "userId" "text" NOT NULL,
    "expiresAt" timestamp(3) without time zone NOT NULL,
    "usedAt" timestamp(3) without time zone,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE "public"."SessionBridgeToken" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."Setting" (
    "key" "text" NOT NULL,
    "value" "text" NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE "public"."Setting" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."Shipment" (
    "id" "text" NOT NULL,
    "orderId" "text" NOT NULL,
    "sellerId" "text" NOT NULL,
    "service" "text" NOT NULL,
    "realCost" numeric(10,2) DEFAULT 0 NOT NULL,
    "sendcloudParcelId" "text",
    "labelUrl" "text",
    "trackingNumber" "text",
    "trackingStatus" "text" DEFAULT 'pending'::"text" NOT NULL,
    "carrier" "text",
    "idempotencyKey" "text" NOT NULL,
    "labelSentToVendorAt" timestamp(3) without time zone,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "methodName" "text",
    "sellerShippingMethodId" "text",
    "chargedAmount" numeric(10,2) DEFAULT 0 NOT NULL,
    "vatBreakdown" "jsonb",
    "stripeTransferId" "text",
    "shippingRefundedAt" timestamp(3) without time zone,
    "shippedAt" timestamp(3) without time zone,
    "deliveredAt" timestamp(3) without time zone,
    "unservedWarnedAt" timestamp(3) without time zone,
    "preparedAt" timestamp(3) without time zone,
    "trackingUrl" "text",
    "handoverRecipientName" "text",
    "handoverRecipientDni" "text",
    "handoverSignedAt" timestamp(3) without time zone,
    "servicePointId" "text",
    "servicePointSnapshot" "jsonb",
    "labelPublicId" "text",
    "handlingNote" "text",
    "costChargedToSeller" boolean DEFAULT false NOT NULL,
    "packlinkReference" "text",
    "packlinkRequestedAt" timestamp(3) without time zone,
    "packlinkServiceId" "text",
    "packlinkQuotedPrice" numeric(10,2),
    "packlinkLastError" "text",
    "packlinkNotice" "text",
    "packlinkState" "text",
    "packlinkSyncedAt" timestamp(3) without time zone,
    "packlinkPaidAt" timestamp(3) without time zone,
    "sellerCoveredAmount" numeric(10,2) DEFAULT 0 NOT NULL,
    "parcelWeightGrams" integer,
    "parcelLengthCm" double precision,
    "parcelWidthCm" double precision,
    "parcelHeightCm" double precision,
    "leadTimeDays" integer DEFAULT 0 NOT NULL,
    "deliveryProofPublicId" "text",
    "deliveryProofUploadedAt" timestamp(3) without time zone,
    "pickupSnapshot" "jsonb"
);


ALTER TABLE "public"."Shipment" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."SupporterSubscription" (
    "id" "text" NOT NULL,
    "userId" "text" NOT NULL,
    "stripeCustomerId" "text",
    "stripeSubscriptionId" "text",
    "status" "public"."SellerSubscriptionStatus" DEFAULT 'NONE'::"public"."SellerSubscriptionStatus" NOT NULL,
    "amountTotal" numeric(10,2),
    "currentPeriodEnd" timestamp(3) without time zone,
    "cancelAtPeriodEnd" boolean DEFAULT false NOT NULL,
    "canceledAt" timestamp(3) without time zone,
    "endedAt" timestamp(3) without time zone,
    "startedAt" timestamp(3) without time zone,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE "public"."SupporterSubscription" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."TaxProfile" (
    "id" "text" NOT NULL,
    "userId" "text" NOT NULL,
    "legalName" "text" NOT NULL,
    "taxId" "text" NOT NULL,
    "fiscalAddressLine1" "text" NOT NULL,
    "fiscalAddressLine2" "text",
    "fiscalCity" "text" NOT NULL,
    "fiscalPostalCode" "text" NOT NULL,
    "fiscalProvince" "text" NOT NULL,
    "fiscalCountry" "text" DEFAULT 'ES'::"text" NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "holdedContactId" "text"
);


ALTER TABLE "public"."TaxProfile" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."TwoFactorBackupCode" (
    "id" "text" NOT NULL,
    "userId" "text" NOT NULL,
    "codeHash" "text" NOT NULL,
    "usedAt" timestamp(3) without time zone,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE "public"."TwoFactorBackupCode" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."User" (
    "id" "text" NOT NULL,
    "email" "text" NOT NULL,
    "passwordHash" "text" NOT NULL,
    "name" "text" NOT NULL,
    "role" "public"."Role" DEFAULT 'BUYER'::"public"."Role" NOT NULL,
    "preferredLocale" "text" DEFAULT 'ca'::"text" NOT NULL,
    "emailVerified" timestamp(3) without time zone,
    "emailVerifyToken" "text",
    "passwordResetToken" "text",
    "passwordResetExpires" timestamp(3) without time zone,
    "suspended" boolean DEFAULT false NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "deletedAt" timestamp(3) without time zone,
    "dateOfBirth" timestamp(3) without time zone,
    "displayAlias" "text",
    "legalTermsAcceptedAt" timestamp(3) without time zone,
    "legalTermsVersion" "text",
    "sessionEpoch" integer DEFAULT 0 NOT NULL,
    "twoFactorEnabled" boolean DEFAULT false NOT NULL,
    "twoFactorSecret" "text",
    "twoFactorPendingSecret" "text",
    "twoFactorEnabledAt" timestamp(3) without time zone,
    "twoFactorLastUsedStep" integer,
    "newsletterOptInAt" timestamp(3) without time zone,
    "newsletterPromptDismissedAt" timestamp(3) without time zone
);


ALTER TABLE "public"."User" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."VerifactuEvent" (
    "id" "text" NOT NULL,
    "type" "text" NOT NULL,
    "payload" "jsonb" DEFAULT '{}'::"jsonb" NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE "public"."VerifactuEvent" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."VerifactuRecord" (
    "id" "text" NOT NULL,
    "invoiceId" "text" NOT NULL,
    "sellerId" "text" NOT NULL,
    "recordType" "text" DEFAULT 'ALTA'::"text" NOT NULL,
    "previousHash" "text",
    "recordHash" "text" NOT NULL,
    "payloadXml" "text" NOT NULL,
    "qrPayload" "text",
    "aeatStatus" "text" DEFAULT 'NOT_SENT'::"text" NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE "public"."VerifactuRecord" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."Wishlist" (
    "id" "text" NOT NULL,
    "userId" "text" NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE "public"."Wishlist" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."WishlistItem" (
    "id" "text" NOT NULL,
    "wishlistId" "text" NOT NULL,
    "productId" "text" NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE "public"."WishlistItem" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."_prisma_migrations" (
    "id" character varying(36) NOT NULL,
    "checksum" character varying(64) NOT NULL,
    "finished_at" timestamp with time zone,
    "migration_name" character varying(255) NOT NULL,
    "logs" "text",
    "rolled_back_at" timestamp with time zone,
    "started_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "applied_steps_count" integer DEFAULT 0 NOT NULL
);


ALTER TABLE "public"."_prisma_migrations" OWNER TO "postgres";


ALTER TABLE ONLY "public"."AccountingEvent"
    ADD CONSTRAINT "AccountingEvent_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."Address"
    ADD CONSTRAINT "Address_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."BillingMandate"
    ADD CONSTRAINT "BillingMandate_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."BlogCommentReport"
    ADD CONSTRAINT "BlogCommentReport_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."BlogComment"
    ADD CONSTRAINT "BlogComment_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."BlogPostMention"
    ADD CONSTRAINT "BlogPostMention_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."BlogPost"
    ADD CONSTRAINT "BlogPost_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."BlogSlugHistory"
    ADD CONSTRAINT "BlogSlugHistory_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."CartItem"
    ADD CONSTRAINT "CartItem_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."CategorySlugHistory"
    ADD CONSTRAINT "CategorySlugHistory_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."Category"
    ADD CONSTRAINT "Category_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."ConsentRecord"
    ADD CONSTRAINT "ConsentRecord_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."ContactMessage"
    ADD CONSTRAINT "ContactMessage_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."ConversationMessage"
    ADD CONSTRAINT "ConversationMessage_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."ConversationReport"
    ADD CONSTRAINT "ConversationReport_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."Conversation"
    ADD CONSTRAINT "Conversation_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."DigitalDownload"
    ADD CONSTRAINT "DigitalDownload_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."DsaNotice"
    ADD CONSTRAINT "DsaNotice_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."ExperienceRedemption"
    ADD CONSTRAINT "ExperienceRedemption_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."InstagramConversationPeer"
    ADD CONSTRAINT "InstagramConversationPeer_pkey" PRIMARY KEY ("igUserId");



ALTER TABLE ONLY "public"."InstagramInboxSync"
    ADD CONSTRAINT "InstagramInboxSync_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."InstagramPrivateReply"
    ADD CONSTRAINT "InstagramPrivateReply_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."InstagramReplyBatch"
    ADD CONSTRAINT "InstagramReplyBatch_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."InvoiceDocument"
    ADD CONSTRAINT "InvoiceDocument_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."InvoiceRecipient"
    ADD CONSTRAINT "InvoiceRecipient_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."InvoiceRequest"
    ADD CONSTRAINT "InvoiceRequest_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."MessageCampaignRecipient"
    ADD CONSTRAINT "MessageCampaignRecipient_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."MessageCampaign"
    ADD CONSTRAINT "MessageCampaign_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."ModerationAction"
    ADD CONSTRAINT "ModerationAction_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."NewsletterSubscriber"
    ADD CONSTRAINT "NewsletterSubscriber_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."NotificationPreference"
    ADD CONSTRAINT "NotificationPreference_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."Notification"
    ADD CONSTRAINT "Notification_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."OrderItem"
    ADD CONSTRAINT "OrderItem_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."Order"
    ADD CONSTRAINT "Order_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."PaymentDispute"
    ADD CONSTRAINT "PaymentDispute_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."Payment"
    ADD CONSTRAINT "Payment_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."PayoutRelease"
    ADD CONSTRAINT "PayoutRelease_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."PhysicalShop"
    ADD CONSTRAINT "PhysicalShop_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."PlatformInvoice"
    ADD CONSTRAINT "PlatformInvoice_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."ProductImage"
    ADD CONSTRAINT "ProductImage_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."ProductSlugHistory"
    ADD CONSTRAINT "ProductSlugHistory_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."ProductVariant"
    ADD CONSTRAINT "ProductVariant_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."Product"
    ADD CONSTRAINT "Product_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."RectificationRequest"
    ADD CONSTRAINT "RectificationRequest_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."Refund"
    ADD CONSTRAINT "Refund_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."ReturnItem"
    ADD CONSTRAINT "ReturnItem_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."ReturnRequest"
    ADD CONSTRAINT "ReturnRequest_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."Review"
    ADD CONSTRAINT "Review_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."SearchQuery"
    ADD CONSTRAINT "SearchQuery_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."SellerDebt"
    ADD CONSTRAINT "SellerDebt_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."SellerProfile"
    ADD CONSTRAINT "SellerProfile_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."SellerSaleInvoice"
    ADD CONSTRAINT "SellerSaleInvoice_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."SellerShippingComment"
    ADD CONSTRAINT "SellerShippingComment_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."SellerShippingGroup"
    ADD CONSTRAINT "SellerShippingGroup_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."SellerShippingMethod"
    ADD CONSTRAINT "SellerShippingMethod_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."SellerShippingRate"
    ADD CONSTRAINT "SellerShippingRate_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."SellerStoreEvent"
    ADD CONSTRAINT "SellerStoreEvent_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."SellerStoreLink"
    ADD CONSTRAINT "SellerStoreLink_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."SellerSubscriptionPayment"
    ADD CONSTRAINT "SellerSubscriptionPayment_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."ServiceRequestContact"
    ADD CONSTRAINT "ServiceRequestContact_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."ServiceRequest"
    ADD CONSTRAINT "ServiceRequest_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."ServicesConversion"
    ADD CONSTRAINT "ServicesConversion_pkey" PRIMARY KEY ("day", "kind", "source", "locale");



ALTER TABLE ONLY "public"."SessionBridgeToken"
    ADD CONSTRAINT "SessionBridgeToken_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."Setting"
    ADD CONSTRAINT "Setting_pkey" PRIMARY KEY ("key");



ALTER TABLE ONLY "public"."Shipment"
    ADD CONSTRAINT "Shipment_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."SupporterSubscription"
    ADD CONSTRAINT "SupporterSubscription_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."TaxProfile"
    ADD CONSTRAINT "TaxProfile_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."TwoFactorBackupCode"
    ADD CONSTRAINT "TwoFactorBackupCode_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."User"
    ADD CONSTRAINT "User_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."VerifactuEvent"
    ADD CONSTRAINT "VerifactuEvent_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."VerifactuRecord"
    ADD CONSTRAINT "VerifactuRecord_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."WishlistItem"
    ADD CONSTRAINT "WishlistItem_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."Wishlist"
    ADD CONSTRAINT "Wishlist_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."_prisma_migrations"
    ADD CONSTRAINT "_prisma_migrations_pkey" PRIMARY KEY ("id");



CREATE UNIQUE INDEX "AccountingEvent_key_key" ON "public"."AccountingEvent" USING "btree" ("key");



CREATE INDEX "AccountingEvent_orderId_idx" ON "public"."AccountingEvent" USING "btree" ("orderId");



CREATE INDEX "AccountingEvent_status_occurredAt_idx" ON "public"."AccountingEvent" USING "btree" ("status", "occurredAt");



CREATE UNIQUE INDEX "AccountingEvent_stripeBalanceTxId_key" ON "public"."AccountingEvent" USING "btree" ("stripeBalanceTxId");



CREATE INDEX "Address_userId_idx" ON "public"."Address" USING "btree" ("userId");



CREATE UNIQUE INDEX "BillingMandate_sellerId_key" ON "public"."BillingMandate" USING "btree" ("sellerId");



CREATE UNIQUE INDEX "BlogCommentReport_commentId_reporterId_key" ON "public"."BlogCommentReport" USING "btree" ("commentId", "reporterId");



CREATE INDEX "BlogCommentReport_resolvedAt_createdAt_idx" ON "public"."BlogCommentReport" USING "btree" ("resolvedAt", "createdAt");



CREATE INDEX "BlogComment_authorId_createdAt_idx" ON "public"."BlogComment" USING "btree" ("authorId", "createdAt");



CREATE INDEX "BlogComment_postId_status_createdAt_idx" ON "public"."BlogComment" USING "btree" ("postId", "status", "createdAt");



CREATE INDEX "BlogPostMention_categoryId_idx" ON "public"."BlogPostMention" USING "btree" ("categoryId");



CREATE INDEX "BlogPostMention_comarcaCode_idx" ON "public"."BlogPostMention" USING "btree" ("comarcaCode");



CREATE INDEX "BlogPostMention_postId_idx" ON "public"."BlogPostMention" USING "btree" ("postId");



CREATE INDEX "BlogPostMention_productId_idx" ON "public"."BlogPostMention" USING "btree" ("productId");



CREATE INDEX "BlogPostMention_sellerId_idx" ON "public"."BlogPostMention" USING "btree" ("sellerId");



CREATE INDEX "BlogPostMention_shopId_idx" ON "public"."BlogPostMention" USING "btree" ("shopId");



CREATE INDEX "BlogPost_site_status_publishedAt_idx" ON "public"."BlogPost" USING "btree" ("site", "status", "publishedAt");



CREATE UNIQUE INDEX "BlogPost_slug_key" ON "public"."BlogPost" USING "btree" ("slug");



CREATE INDEX "BlogSlugHistory_postId_idx" ON "public"."BlogSlugHistory" USING "btree" ("postId");



CREATE UNIQUE INDEX "BlogSlugHistory_slug_key" ON "public"."BlogSlugHistory" USING "btree" ("slug");



CREATE INDEX "CartItem_sessionId_idx" ON "public"."CartItem" USING "btree" ("sessionId");



CREATE INDEX "CartItem_userId_idx" ON "public"."CartItem" USING "btree" ("userId");



CREATE INDEX "CartItem_variantId_idx" ON "public"."CartItem" USING "btree" ("variantId");



CREATE INDEX "CategorySlugHistory_categoryId_idx" ON "public"."CategorySlugHistory" USING "btree" ("categoryId");



CREATE UNIQUE INDEX "CategorySlugHistory_slug_key" ON "public"."CategorySlugHistory" USING "btree" ("slug");



CREATE INDEX "Category_parentId_idx" ON "public"."Category" USING "btree" ("parentId");



CREATE UNIQUE INDEX "Category_slug_key" ON "public"."Category" USING "btree" ("slug");



CREATE INDEX "Category_sortOrder_idx" ON "public"."Category" USING "btree" ("sortOrder");



CREATE INDEX "ConsentRecord_userId_type_idx" ON "public"."ConsentRecord" USING "btree" ("userId", "type");



CREATE INDEX "ContactMessage_handled_createdAt_idx" ON "public"."ContactMessage" USING "btree" ("handled", "createdAt");



CREATE INDEX "ContactMessage_reason_idx" ON "public"."ContactMessage" USING "btree" ("reason");



CREATE INDEX "ConversationMessage_conversationId_createdAt_idx" ON "public"."ConversationMessage" USING "btree" ("conversationId", "createdAt");



CREATE INDEX "ConversationReport_conversationId_idx" ON "public"."ConversationReport" USING "btree" ("conversationId");



CREATE INDEX "ConversationReport_resolvedAt_createdAt_idx" ON "public"."ConversationReport" USING "btree" ("resolvedAt", "createdAt");



CREATE UNIQUE INDEX "Conversation_key_key" ON "public"."Conversation" USING "btree" ("key");



CREATE INDEX "Conversation_lastMessageAt_idx" ON "public"."Conversation" USING "btree" ("lastMessageAt");



CREATE INDEX "Conversation_sellerId_lastMessageAt_idx" ON "public"."Conversation" USING "btree" ("sellerId", "lastMessageAt");



CREATE INDEX "Conversation_sellerUnreadSince_idx" ON "public"."Conversation" USING "btree" ("sellerUnreadSince");



CREATE INDEX "Conversation_userId_lastMessageAt_idx" ON "public"."Conversation" USING "btree" ("userId", "lastMessageAt");



CREATE INDEX "Conversation_userUnreadSince_idx" ON "public"."Conversation" USING "btree" ("userUnreadSince");



CREATE INDEX "DigitalDownload_orderItemId_idx" ON "public"."DigitalDownload" USING "btree" ("orderItemId");



CREATE INDEX "DigitalDownload_userId_idx" ON "public"."DigitalDownload" USING "btree" ("userId");



CREATE INDEX "DsaNotice_createdAt_idx" ON "public"."DsaNotice" USING "btree" ("createdAt");



CREATE INDEX "DsaNotice_status_priority_idx" ON "public"."DsaNotice" USING "btree" ("status", "priority");



CREATE INDEX "DsaNotice_targetType_targetId_idx" ON "public"."DsaNotice" USING "btree" ("targetType", "targetId");



CREATE INDEX "ExperienceRedemption_buyerId_idx" ON "public"."ExperienceRedemption" USING "btree" ("buyerId");



CREATE UNIQUE INDEX "ExperienceRedemption_code_key" ON "public"."ExperienceRedemption" USING "btree" ("code");



CREATE INDEX "ExperienceRedemption_orderId_idx" ON "public"."ExperienceRedemption" USING "btree" ("orderId");



CREATE UNIQUE INDEX "ExperienceRedemption_orderItemId_unitIndex_key" ON "public"."ExperienceRedemption" USING "btree" ("orderItemId", "unitIndex");



CREATE INDEX "ExperienceRedemption_sellerId_status_idx" ON "public"."ExperienceRedemption" USING "btree" ("sellerId", "status");



CREATE INDEX "InstagramPrivateReply_createdAt_idx" ON "public"."InstagramPrivateReply" USING "btree" ("createdAt");



CREATE INDEX "InstagramPrivateReply_igUserId_idx" ON "public"."InstagramPrivateReply" USING "btree" ("igUserId");



CREATE UNIQUE INDEX "InstagramPrivateReply_mediaId_igUserId_key" ON "public"."InstagramPrivateReply" USING "btree" ("mediaId", "igUserId");



CREATE INDEX "InstagramPrivateReply_status_updatedAt_idx" ON "public"."InstagramPrivateReply" USING "btree" ("status", "updatedAt");



CREATE INDEX "InstagramReplyBatch_mediaId_createdAt_idx" ON "public"."InstagramReplyBatch" USING "btree" ("mediaId", "createdAt");



CREATE INDEX "InstagramReplyBatch_status_pausedUntil_idx" ON "public"."InstagramReplyBatch" USING "btree" ("status", "pausedUntil");



CREATE UNIQUE INDEX "InvoiceDocument_invoiceRecipientId_key" ON "public"."InvoiceDocument" USING "btree" ("invoiceRecipientId");



CREATE UNIQUE INDEX "InvoiceRecipient_invoiceRequestId_sellerId_key" ON "public"."InvoiceRecipient" USING "btree" ("invoiceRequestId", "sellerId");



CREATE INDEX "InvoiceRecipient_sellerId_status_idx" ON "public"."InvoiceRecipient" USING "btree" ("sellerId", "status");



CREATE INDEX "InvoiceRequest_expiresAt_idx" ON "public"."InvoiceRequest" USING "btree" ("expiresAt");



CREATE UNIQUE INDEX "InvoiceRequest_orderId_buyerId_key" ON "public"."InvoiceRequest" USING "btree" ("orderId", "buyerId");



CREATE INDEX "InvoiceRequest_status_idx" ON "public"."InvoiceRequest" USING "btree" ("status");



CREATE INDEX "MessageCampaignRecipient_campaignId_status_idx" ON "public"."MessageCampaignRecipient" USING "btree" ("campaignId", "status");



CREATE UNIQUE INDEX "MessageCampaignRecipient_campaignId_subscriberId_key" ON "public"."MessageCampaignRecipient" USING "btree" ("campaignId", "subscriberId");



CREATE UNIQUE INDEX "MessageCampaignRecipient_campaignId_userId_key" ON "public"."MessageCampaignRecipient" USING "btree" ("campaignId", "userId");



CREATE UNIQUE INDEX "MessageCampaignRecipient_unsubscribeToken_key" ON "public"."MessageCampaignRecipient" USING "btree" ("unsubscribeToken");



CREATE INDEX "MessageCampaign_status_scheduledAt_idx" ON "public"."MessageCampaign" USING "btree" ("status", "scheduledAt");



CREATE INDEX "ModerationAction_createdAt_idx" ON "public"."ModerationAction" USING "btree" ("createdAt");



CREATE INDEX "ModerationAction_reviewId_idx" ON "public"."ModerationAction" USING "btree" ("reviewId");



CREATE INDEX "ModerationAction_sellerId_idx" ON "public"."ModerationAction" USING "btree" ("sellerId");



CREATE INDEX "NewsletterSubscriber_confirmedAt_unsubscribedAt_idx" ON "public"."NewsletterSubscriber" USING "btree" ("confirmedAt", "unsubscribedAt");



CREATE UNIQUE INDEX "NewsletterSubscriber_email_key" ON "public"."NewsletterSubscriber" USING "btree" ("email");



CREATE UNIQUE INDEX "NewsletterSubscriber_token_key" ON "public"."NewsletterSubscriber" USING "btree" ("token");



CREATE UNIQUE INDEX "NotificationPreference_userId_type_key" ON "public"."NotificationPreference" USING "btree" ("userId", "type");



CREATE INDEX "Notification_userId_createdAt_idx" ON "public"."Notification" USING "btree" ("userId", "createdAt");



CREATE INDEX "Notification_userId_readAt_idx" ON "public"."Notification" USING "btree" ("userId", "readAt");



CREATE INDEX "OrderItem_orderId_idx" ON "public"."OrderItem" USING "btree" ("orderId");



CREATE INDEX "OrderItem_productId_idx" ON "public"."OrderItem" USING "btree" ("productId");



CREATE INDEX "OrderItem_sellerId_idx" ON "public"."OrderItem" USING "btree" ("sellerId");



CREATE INDEX "OrderItem_shipmentId_idx" ON "public"."OrderItem" USING "btree" ("shipmentId");



CREATE INDEX "OrderItem_variantId_idx" ON "public"."OrderItem" USING "btree" ("variantId");



CREATE INDEX "Order_buyerId_idx" ON "public"."Order" USING "btree" ("buyerId");



CREATE INDEX "Order_createdAt_idx" ON "public"."Order" USING "btree" ("createdAt");



CREATE UNIQUE INDEX "Order_orderNumber_key" ON "public"."Order" USING "btree" ("orderNumber");



CREATE INDEX "Order_status_idx" ON "public"."Order" USING "btree" ("status");



CREATE INDEX "PaymentDispute_closedAt_idx" ON "public"."PaymentDispute" USING "btree" ("closedAt");



CREATE INDEX "PaymentDispute_orderId_closedAt_idx" ON "public"."PaymentDispute" USING "btree" ("orderId", "closedAt");



CREATE INDEX "PaymentDispute_stripeChargeId_idx" ON "public"."PaymentDispute" USING "btree" ("stripeChargeId");



CREATE UNIQUE INDEX "PaymentDispute_stripeObjectId_key" ON "public"."PaymentDispute" USING "btree" ("stripeObjectId");



CREATE UNIQUE INDEX "Payment_orderId_key" ON "public"."Payment" USING "btree" ("orderId");



CREATE INDEX "Payment_status_idx" ON "public"."Payment" USING "btree" ("status");



CREATE INDEX "PayoutRelease_orderId_idx" ON "public"."PayoutRelease" USING "btree" ("orderId");



CREATE INDEX "PayoutRelease_releasedAt_idx" ON "public"."PayoutRelease" USING "btree" ("releasedAt");



CREATE INDEX "PayoutRelease_sellerId_idx" ON "public"."PayoutRelease" USING "btree" ("sellerId");



CREATE UNIQUE INDEX "PayoutRelease_unitKey_key" ON "public"."PayoutRelease" USING "btree" ("unitKey");



CREATE INDEX "PhysicalShop_sellerId_idx" ON "public"."PhysicalShop" USING "btree" ("sellerId");



CREATE UNIQUE INDEX "PhysicalShop_slug_key" ON "public"."PhysicalShop" USING "btree" ("slug");



CREATE INDEX "PhysicalShop_status_idx" ON "public"."PhysicalShop" USING "btree" ("status");



CREATE INDEX "PlatformInvoice_concept_period_idx" ON "public"."PlatformInvoice" USING "btree" ("concept", "period");



CREATE UNIQUE INDEX "PlatformInvoice_holdedInvoiceId_key" ON "public"."PlatformInvoice" USING "btree" ("holdedInvoiceId");



CREATE INDEX "PlatformInvoice_orderId_idx" ON "public"."PlatformInvoice" USING "btree" ("orderId");



CREATE UNIQUE INDEX "PlatformInvoice_orderKey_key" ON "public"."PlatformInvoice" USING "btree" ("orderKey");



CREATE INDEX "PlatformInvoice_rectifiesId_idx" ON "public"."PlatformInvoice" USING "btree" ("rectifiesId");



CREATE INDEX "PlatformInvoice_returnRequestId_idx" ON "public"."PlatformInvoice" USING "btree" ("returnRequestId");



CREATE UNIQUE INDEX "PlatformInvoice_sellerId_period_concept_key" ON "public"."PlatformInvoice" USING "btree" ("sellerId", "period", "concept");



CREATE INDEX "PlatformInvoice_sourceOrderId_idx" ON "public"."PlatformInvoice" USING "btree" ("sourceOrderId");



CREATE INDEX "PlatformInvoice_status_idx" ON "public"."PlatformInvoice" USING "btree" ("status");



CREATE INDEX "ProductImage_productId_idx" ON "public"."ProductImage" USING "btree" ("productId");



CREATE INDEX "ProductSlugHistory_productId_idx" ON "public"."ProductSlugHistory" USING "btree" ("productId");



CREATE UNIQUE INDEX "ProductSlugHistory_slug_key" ON "public"."ProductSlugHistory" USING "btree" ("slug");



CREATE INDEX "ProductVariant_isbn_idx" ON "public"."ProductVariant" USING "btree" ("isbn");



CREATE INDEX "ProductVariant_productId_idx" ON "public"."ProductVariant" USING "btree" ("productId");



CREATE INDEX "Product_categoryId_idx" ON "public"."Product" USING "btree" ("categoryId");



CREATE INDEX "Product_createdAt_idx" ON "public"."Product" USING "btree" ("createdAt");



CREATE INDEX "Product_isbn_idx" ON "public"."Product" USING "btree" ("isbn");



CREATE INDEX "Product_ratingAvg_idx" ON "public"."Product" USING "btree" ("ratingAvg");



CREATE INDEX "Product_sellerId_idx" ON "public"."Product" USING "btree" ("sellerId");



CREATE INDEX "Product_shippingGroupId_idx" ON "public"."Product" USING "btree" ("shippingGroupId");



CREATE UNIQUE INDEX "Product_slug_key" ON "public"."Product" USING "btree" ("slug");



CREATE INDEX "Product_status_categoryId_idx" ON "public"."Product" USING "btree" ("status", "categoryId");



CREATE INDEX "Product_status_idx" ON "public"."Product" USING "btree" ("status");



CREATE INDEX "Product_status_origin_idx" ON "public"."Product" USING "btree" ("status", "origin");



CREATE INDEX "Product_totalPrice_idx" ON "public"."Product" USING "btree" ("totalPrice");



CREATE INDEX "RectificationRequest_invoiceRecipientId_idx" ON "public"."RectificationRequest" USING "btree" ("invoiceRecipientId");



CREATE INDEX "RectificationRequest_status_idx" ON "public"."RectificationRequest" USING "btree" ("status");



CREATE INDEX "Refund_orderItemId_idx" ON "public"."Refund" USING "btree" ("orderItemId");



CREATE INDEX "Refund_paymentId_idx" ON "public"."Refund" USING "btree" ("paymentId");



CREATE UNIQUE INDEX "Refund_stripeRefundId_key" ON "public"."Refund" USING "btree" ("stripeRefundId");



CREATE INDEX "ReturnItem_orderItemId_idx" ON "public"."ReturnItem" USING "btree" ("orderItemId");



CREATE INDEX "ReturnItem_returnRequestId_idx" ON "public"."ReturnItem" USING "btree" ("returnRequestId");



CREATE INDEX "ReturnRequest_buyerId_idx" ON "public"."ReturnRequest" USING "btree" ("buyerId");



CREATE INDEX "ReturnRequest_orderId_idx" ON "public"."ReturnRequest" USING "btree" ("orderId");



CREATE INDEX "ReturnRequest_sellerId_idx" ON "public"."ReturnRequest" USING "btree" ("sellerId");



CREATE INDEX "ReturnRequest_status_idx" ON "public"."ReturnRequest" USING "btree" ("status");



CREATE INDEX "Review_orderId_idx" ON "public"."Review" USING "btree" ("orderId");



CREATE INDEX "Review_productId_idx" ON "public"."Review" USING "btree" ("productId");



CREATE INDEX "Review_productId_moderationStatus_idx" ON "public"."Review" USING "btree" ("productId", "moderationStatus");



CREATE UNIQUE INDEX "Review_productId_userId_key" ON "public"."Review" USING "btree" ("productId", "userId");



CREATE INDEX "Review_userId_idx" ON "public"."Review" USING "btree" ("userId");



CREATE INDEX "SearchQuery_createdAt_idx" ON "public"."SearchQuery" USING "btree" ("createdAt");



CREATE INDEX "SearchQuery_queryNormalized_idx" ON "public"."SearchQuery" USING "btree" ("queryNormalized");



CREATE INDEX "SearchQuery_resultCount_createdAt_idx" ON "public"."SearchQuery" USING "btree" ("resultCount", "createdAt");



CREATE INDEX "SellerDebt_sellerId_settledAt_idx" ON "public"."SellerDebt" USING "btree" ("sellerId", "settledAt");



CREATE UNIQUE INDEX "SellerDebt_shipmentId_kind_key" ON "public"."SellerDebt" USING "btree" ("shipmentId", "kind");



CREATE UNIQUE INDEX "SellerProfile_holdedContactId_key" ON "public"."SellerProfile" USING "btree" ("holdedContactId");



CREATE UNIQUE INDEX "SellerProfile_slug_key" ON "public"."SellerProfile" USING "btree" ("slug");



CREATE INDEX "SellerProfile_status_idx" ON "public"."SellerProfile" USING "btree" ("status");



CREATE UNIQUE INDEX "SellerProfile_stripeAccountId_key" ON "public"."SellerProfile" USING "btree" ("stripeAccountId");



CREATE UNIQUE INDEX "SellerProfile_stripeCustomerId_key" ON "public"."SellerProfile" USING "btree" ("stripeCustomerId");



CREATE UNIQUE INDEX "SellerProfile_stripeSubscriptionId_key" ON "public"."SellerProfile" USING "btree" ("stripeSubscriptionId");



CREATE UNIQUE INDEX "SellerProfile_userId_key" ON "public"."SellerProfile" USING "btree" ("userId");



CREATE INDEX "SellerSaleInvoice_buyerId_idx" ON "public"."SellerSaleInvoice" USING "btree" ("buyerId");



CREATE INDEX "SellerSaleInvoice_orderId_idx" ON "public"."SellerSaleInvoice" USING "btree" ("orderId");



CREATE INDEX "SellerSaleInvoice_rectifiesId_idx" ON "public"."SellerSaleInvoice" USING "btree" ("rectifiesId");



CREATE UNIQUE INDEX "SellerSaleInvoice_rectifyIdempotencyKey_key" ON "public"."SellerSaleInvoice" USING "btree" ("rectifyIdempotencyKey");



CREATE INDEX "SellerSaleInvoice_returnRequestId_idx" ON "public"."SellerSaleInvoice" USING "btree" ("returnRequestId");



CREATE UNIQUE INDEX "SellerSaleInvoice_saleIdempotencyKey_key" ON "public"."SellerSaleInvoice" USING "btree" ("saleIdempotencyKey");



CREATE UNIQUE INDEX "SellerSaleInvoice_sellerId_series_number_key" ON "public"."SellerSaleInvoice" USING "btree" ("sellerId", "series", "number");



CREATE INDEX "SellerSaleInvoice_sellerId_status_idx" ON "public"."SellerSaleInvoice" USING "btree" ("sellerId", "status");



CREATE INDEX "SellerShippingComment_sellerId_createdAt_idx" ON "public"."SellerShippingComment" USING "btree" ("sellerId", "createdAt");



CREATE INDEX "SellerShippingGroup_sellerId_idx" ON "public"."SellerShippingGroup" USING "btree" ("sellerId");



CREATE INDEX "SellerShippingMethod_sellerId_idx" ON "public"."SellerShippingMethod" USING "btree" ("sellerId");



CREATE INDEX "SellerShippingRate_groupId_idx" ON "public"."SellerShippingRate" USING "btree" ("groupId");



CREATE INDEX "SellerShippingRate_methodId_idx" ON "public"."SellerShippingRate" USING "btree" ("methodId");



CREATE INDEX "SellerStoreEvent_createdAt_idx" ON "public"."SellerStoreEvent" USING "btree" ("createdAt");



CREATE INDEX "SellerStoreEvent_productId_createdAt_idx" ON "public"."SellerStoreEvent" USING "btree" ("productId", "createdAt");



CREATE INDEX "SellerStoreEvent_sellerId_createdAt_idx" ON "public"."SellerStoreEvent" USING "btree" ("sellerId", "createdAt");



CREATE UNIQUE INDEX "SellerStoreLink_sellerId_kind_key" ON "public"."SellerStoreLink" USING "btree" ("sellerId", "kind");



CREATE INDEX "SellerSubscriptionPayment_sellerId_createdAt_idx" ON "public"."SellerSubscriptionPayment" USING "btree" ("sellerId", "createdAt");



CREATE INDEX "SellerSubscriptionPayment_status_idx" ON "public"."SellerSubscriptionPayment" USING "btree" ("status");



CREATE UNIQUE INDEX "SellerSubscriptionPayment_stripeInvoiceId_key" ON "public"."SellerSubscriptionPayment" USING "btree" ("stripeInvoiceId");



CREATE INDEX "SellerSubscriptionPayment_supporterUserId_createdAt_idx" ON "public"."SellerSubscriptionPayment" USING "btree" ("supporterUserId", "createdAt");



CREATE UNIQUE INDEX "ServiceRequestContact_requestId_sellerId_key" ON "public"."ServiceRequestContact" USING "btree" ("requestId", "sellerId");



CREATE INDEX "ServiceRequestContact_sellerId_createdAt_idx" ON "public"."ServiceRequestContact" USING "btree" ("sellerId", "createdAt");



CREATE INDEX "ServiceRequest_authorId_status_idx" ON "public"."ServiceRequest" USING "btree" ("authorId", "status");



CREATE INDEX "ServiceRequest_status_expiresAt_createdAt_idx" ON "public"."ServiceRequest" USING "btree" ("status", "expiresAt", "createdAt");



CREATE INDEX "SessionBridgeToken_expiresAt_idx" ON "public"."SessionBridgeToken" USING "btree" ("expiresAt");



CREATE UNIQUE INDEX "SessionBridgeToken_tokenHash_key" ON "public"."SessionBridgeToken" USING "btree" ("tokenHash");



CREATE UNIQUE INDEX "Shipment_idempotencyKey_key" ON "public"."Shipment" USING "btree" ("idempotencyKey");



CREATE INDEX "Shipment_orderId_idx" ON "public"."Shipment" USING "btree" ("orderId");



CREATE INDEX "Shipment_sellerId_idx" ON "public"."Shipment" USING "btree" ("sellerId");



CREATE INDEX "Shipment_trackingNumber_idx" ON "public"."Shipment" USING "btree" ("trackingNumber");



CREATE INDEX "SupporterSubscription_status_idx" ON "public"."SupporterSubscription" USING "btree" ("status");



CREATE UNIQUE INDEX "SupporterSubscription_stripeCustomerId_key" ON "public"."SupporterSubscription" USING "btree" ("stripeCustomerId");



CREATE UNIQUE INDEX "SupporterSubscription_stripeSubscriptionId_key" ON "public"."SupporterSubscription" USING "btree" ("stripeSubscriptionId");



CREATE UNIQUE INDEX "SupporterSubscription_userId_key" ON "public"."SupporterSubscription" USING "btree" ("userId");



CREATE UNIQUE INDEX "TaxProfile_holdedContactId_key" ON "public"."TaxProfile" USING "btree" ("holdedContactId");



CREATE UNIQUE INDEX "TaxProfile_userId_key" ON "public"."TaxProfile" USING "btree" ("userId");



CREATE INDEX "TwoFactorBackupCode_userId_codeHash_idx" ON "public"."TwoFactorBackupCode" USING "btree" ("userId", "codeHash");



CREATE UNIQUE INDEX "User_emailVerifyToken_key" ON "public"."User" USING "btree" ("emailVerifyToken");



CREATE UNIQUE INDEX "User_email_key" ON "public"."User" USING "btree" ("email");



CREATE UNIQUE INDEX "User_passwordResetToken_key" ON "public"."User" USING "btree" ("passwordResetToken");



CREATE INDEX "User_role_idx" ON "public"."User" USING "btree" ("role");



CREATE INDEX "VerifactuEvent_type_createdAt_idx" ON "public"."VerifactuEvent" USING "btree" ("type", "createdAt");



CREATE UNIQUE INDEX "VerifactuRecord_invoiceId_key" ON "public"."VerifactuRecord" USING "btree" ("invoiceId");



CREATE INDEX "VerifactuRecord_sellerId_createdAt_idx" ON "public"."VerifactuRecord" USING "btree" ("sellerId", "createdAt");



CREATE INDEX "WishlistItem_wishlistId_idx" ON "public"."WishlistItem" USING "btree" ("wishlistId");



CREATE UNIQUE INDEX "WishlistItem_wishlistId_productId_key" ON "public"."WishlistItem" USING "btree" ("wishlistId", "productId");



CREATE UNIQUE INDEX "Wishlist_userId_key" ON "public"."Wishlist" USING "btree" ("userId");



ALTER TABLE ONLY "public"."Address"
    ADD CONSTRAINT "Address_userId_fkey" FOREIGN KEY ("userId") REFERENCES "public"."User"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."BillingMandate"
    ADD CONSTRAINT "BillingMandate_sellerId_fkey" FOREIGN KEY ("sellerId") REFERENCES "public"."SellerProfile"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."BlogCommentReport"
    ADD CONSTRAINT "BlogCommentReport_commentId_fkey" FOREIGN KEY ("commentId") REFERENCES "public"."BlogComment"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."BlogCommentReport"
    ADD CONSTRAINT "BlogCommentReport_reporterId_fkey" FOREIGN KEY ("reporterId") REFERENCES "public"."User"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."BlogComment"
    ADD CONSTRAINT "BlogComment_authorId_fkey" FOREIGN KEY ("authorId") REFERENCES "public"."User"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."BlogComment"
    ADD CONSTRAINT "BlogComment_postId_fkey" FOREIGN KEY ("postId") REFERENCES "public"."BlogPost"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."BlogPostMention"
    ADD CONSTRAINT "BlogPostMention_categoryId_fkey" FOREIGN KEY ("categoryId") REFERENCES "public"."Category"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."BlogPostMention"
    ADD CONSTRAINT "BlogPostMention_postId_fkey" FOREIGN KEY ("postId") REFERENCES "public"."BlogPost"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."BlogPostMention"
    ADD CONSTRAINT "BlogPostMention_productId_fkey" FOREIGN KEY ("productId") REFERENCES "public"."Product"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."BlogPostMention"
    ADD CONSTRAINT "BlogPostMention_sellerId_fkey" FOREIGN KEY ("sellerId") REFERENCES "public"."SellerProfile"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."BlogPostMention"
    ADD CONSTRAINT "BlogPostMention_shopId_fkey" FOREIGN KEY ("shopId") REFERENCES "public"."PhysicalShop"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."BlogPost"
    ADD CONSTRAINT "BlogPost_authorId_fkey" FOREIGN KEY ("authorId") REFERENCES "public"."User"("id") ON UPDATE CASCADE ON DELETE SET NULL;



ALTER TABLE ONLY "public"."BlogPost"
    ADD CONSTRAINT "BlogPost_categoryId_fkey" FOREIGN KEY ("categoryId") REFERENCES "public"."Category"("id") ON UPDATE CASCADE ON DELETE SET NULL;



ALTER TABLE ONLY "public"."BlogSlugHistory"
    ADD CONSTRAINT "BlogSlugHistory_postId_fkey" FOREIGN KEY ("postId") REFERENCES "public"."BlogPost"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."CartItem"
    ADD CONSTRAINT "CartItem_productId_fkey" FOREIGN KEY ("productId") REFERENCES "public"."Product"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."CartItem"
    ADD CONSTRAINT "CartItem_userId_fkey" FOREIGN KEY ("userId") REFERENCES "public"."User"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."CartItem"
    ADD CONSTRAINT "CartItem_variantId_fkey" FOREIGN KEY ("variantId") REFERENCES "public"."ProductVariant"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."CategorySlugHistory"
    ADD CONSTRAINT "CategorySlugHistory_categoryId_fkey" FOREIGN KEY ("categoryId") REFERENCES "public"."Category"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."Category"
    ADD CONSTRAINT "Category_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "public"."Category"("id") ON UPDATE CASCADE ON DELETE SET NULL;



ALTER TABLE ONLY "public"."ConsentRecord"
    ADD CONSTRAINT "ConsentRecord_userId_fkey" FOREIGN KEY ("userId") REFERENCES "public"."User"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."ConversationMessage"
    ADD CONSTRAINT "ConversationMessage_conversationId_fkey" FOREIGN KEY ("conversationId") REFERENCES "public"."Conversation"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."ConversationReport"
    ADD CONSTRAINT "ConversationReport_conversationId_fkey" FOREIGN KEY ("conversationId") REFERENCES "public"."Conversation"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."Conversation"
    ADD CONSTRAINT "Conversation_requestId_fkey" FOREIGN KEY ("requestId") REFERENCES "public"."ServiceRequest"("id") ON UPDATE CASCADE ON DELETE SET NULL;



ALTER TABLE ONLY "public"."Conversation"
    ADD CONSTRAINT "Conversation_sellerId_fkey" FOREIGN KEY ("sellerId") REFERENCES "public"."SellerProfile"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."Conversation"
    ADD CONSTRAINT "Conversation_shopId_fkey" FOREIGN KEY ("shopId") REFERENCES "public"."PhysicalShop"("id") ON UPDATE CASCADE ON DELETE SET NULL;



ALTER TABLE ONLY "public"."Conversation"
    ADD CONSTRAINT "Conversation_userId_fkey" FOREIGN KEY ("userId") REFERENCES "public"."User"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."DigitalDownload"
    ADD CONSTRAINT "DigitalDownload_orderItemId_fkey" FOREIGN KEY ("orderItemId") REFERENCES "public"."OrderItem"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."DigitalDownload"
    ADD CONSTRAINT "DigitalDownload_userId_fkey" FOREIGN KEY ("userId") REFERENCES "public"."User"("id") ON UPDATE CASCADE ON DELETE SET NULL;



ALTER TABLE ONLY "public"."ExperienceRedemption"
    ADD CONSTRAINT "ExperienceRedemption_buyerId_fkey" FOREIGN KEY ("buyerId") REFERENCES "public"."User"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."ExperienceRedemption"
    ADD CONSTRAINT "ExperienceRedemption_orderId_fkey" FOREIGN KEY ("orderId") REFERENCES "public"."Order"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."ExperienceRedemption"
    ADD CONSTRAINT "ExperienceRedemption_orderItemId_fkey" FOREIGN KEY ("orderItemId") REFERENCES "public"."OrderItem"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."ExperienceRedemption"
    ADD CONSTRAINT "ExperienceRedemption_sellerId_fkey" FOREIGN KEY ("sellerId") REFERENCES "public"."SellerProfile"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."InstagramPrivateReply"
    ADD CONSTRAINT "InstagramPrivateReply_batchId_fkey" FOREIGN KEY ("batchId") REFERENCES "public"."InstagramReplyBatch"("id") ON UPDATE CASCADE ON DELETE SET NULL;



ALTER TABLE ONLY "public"."InvoiceDocument"
    ADD CONSTRAINT "InvoiceDocument_invoiceRecipientId_fkey" FOREIGN KEY ("invoiceRecipientId") REFERENCES "public"."InvoiceRecipient"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."InvoiceDocument"
    ADD CONSTRAINT "InvoiceDocument_uploadedByUserId_fkey" FOREIGN KEY ("uploadedByUserId") REFERENCES "public"."User"("id") ON UPDATE CASCADE ON DELETE RESTRICT;



ALTER TABLE ONLY "public"."InvoiceRecipient"
    ADD CONSTRAINT "InvoiceRecipient_invoiceRequestId_fkey" FOREIGN KEY ("invoiceRequestId") REFERENCES "public"."InvoiceRequest"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."InvoiceRecipient"
    ADD CONSTRAINT "InvoiceRecipient_sellerId_fkey" FOREIGN KEY ("sellerId") REFERENCES "public"."SellerProfile"("id") ON UPDATE CASCADE ON DELETE RESTRICT;



ALTER TABLE ONLY "public"."InvoiceRequest"
    ADD CONSTRAINT "InvoiceRequest_buyerId_fkey" FOREIGN KEY ("buyerId") REFERENCES "public"."User"("id") ON UPDATE CASCADE ON DELETE RESTRICT;



ALTER TABLE ONLY "public"."InvoiceRequest"
    ADD CONSTRAINT "InvoiceRequest_orderId_fkey" FOREIGN KEY ("orderId") REFERENCES "public"."Order"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."MessageCampaignRecipient"
    ADD CONSTRAINT "MessageCampaignRecipient_campaignId_fkey" FOREIGN KEY ("campaignId") REFERENCES "public"."MessageCampaign"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."MessageCampaignRecipient"
    ADD CONSTRAINT "MessageCampaignRecipient_subscriberId_fkey" FOREIGN KEY ("subscriberId") REFERENCES "public"."NewsletterSubscriber"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."MessageCampaignRecipient"
    ADD CONSTRAINT "MessageCampaignRecipient_userId_fkey" FOREIGN KEY ("userId") REFERENCES "public"."User"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."MessageCampaign"
    ADD CONSTRAINT "MessageCampaign_createdById_fkey" FOREIGN KEY ("createdById") REFERENCES "public"."User"("id") ON UPDATE CASCADE ON DELETE SET NULL;



ALTER TABLE ONLY "public"."ModerationAction"
    ADD CONSTRAINT "ModerationAction_actorId_fkey" FOREIGN KEY ("actorId") REFERENCES "public"."User"("id") ON UPDATE CASCADE ON DELETE SET NULL;



ALTER TABLE ONLY "public"."ModerationAction"
    ADD CONSTRAINT "ModerationAction_sellerId_fkey" FOREIGN KEY ("sellerId") REFERENCES "public"."SellerProfile"("id") ON UPDATE CASCADE ON DELETE SET NULL;



ALTER TABLE ONLY "public"."NotificationPreference"
    ADD CONSTRAINT "NotificationPreference_userId_fkey" FOREIGN KEY ("userId") REFERENCES "public"."User"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."Notification"
    ADD CONSTRAINT "Notification_userId_fkey" FOREIGN KEY ("userId") REFERENCES "public"."User"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."OrderItem"
    ADD CONSTRAINT "OrderItem_orderId_fkey" FOREIGN KEY ("orderId") REFERENCES "public"."Order"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."OrderItem"
    ADD CONSTRAINT "OrderItem_productId_fkey" FOREIGN KEY ("productId") REFERENCES "public"."Product"("id") ON UPDATE CASCADE ON DELETE SET NULL;



ALTER TABLE ONLY "public"."OrderItem"
    ADD CONSTRAINT "OrderItem_sellerId_fkey" FOREIGN KEY ("sellerId") REFERENCES "public"."SellerProfile"("id") ON UPDATE CASCADE ON DELETE RESTRICT;



ALTER TABLE ONLY "public"."OrderItem"
    ADD CONSTRAINT "OrderItem_shipmentId_fkey" FOREIGN KEY ("shipmentId") REFERENCES "public"."Shipment"("id") ON UPDATE CASCADE ON DELETE SET NULL;



ALTER TABLE ONLY "public"."OrderItem"
    ADD CONSTRAINT "OrderItem_variantId_fkey" FOREIGN KEY ("variantId") REFERENCES "public"."ProductVariant"("id") ON UPDATE CASCADE ON DELETE SET NULL;



ALTER TABLE ONLY "public"."Order"
    ADD CONSTRAINT "Order_buyerId_fkey" FOREIGN KEY ("buyerId") REFERENCES "public"."User"("id") ON UPDATE CASCADE ON DELETE RESTRICT;



ALTER TABLE ONLY "public"."PaymentDispute"
    ADD CONSTRAINT "PaymentDispute_orderId_fkey" FOREIGN KEY ("orderId") REFERENCES "public"."Order"("id") ON UPDATE CASCADE ON DELETE SET NULL;



ALTER TABLE ONLY "public"."Payment"
    ADD CONSTRAINT "Payment_orderId_fkey" FOREIGN KEY ("orderId") REFERENCES "public"."Order"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."PayoutRelease"
    ADD CONSTRAINT "PayoutRelease_orderId_fkey" FOREIGN KEY ("orderId") REFERENCES "public"."Order"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."PayoutRelease"
    ADD CONSTRAINT "PayoutRelease_sellerId_fkey" FOREIGN KEY ("sellerId") REFERENCES "public"."SellerProfile"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."PhysicalShop"
    ADD CONSTRAINT "PhysicalShop_sellerId_fkey" FOREIGN KEY ("sellerId") REFERENCES "public"."SellerProfile"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."PlatformInvoice"
    ADD CONSTRAINT "PlatformInvoice_buyerId_fkey" FOREIGN KEY ("buyerId") REFERENCES "public"."User"("id") ON UPDATE CASCADE ON DELETE SET NULL;



ALTER TABLE ONLY "public"."PlatformInvoice"
    ADD CONSTRAINT "PlatformInvoice_orderId_fkey" FOREIGN KEY ("orderId") REFERENCES "public"."Order"("id") ON UPDATE CASCADE ON DELETE SET NULL;



ALTER TABLE ONLY "public"."PlatformInvoice"
    ADD CONSTRAINT "PlatformInvoice_rectifiesId_fkey" FOREIGN KEY ("rectifiesId") REFERENCES "public"."PlatformInvoice"("id") ON UPDATE CASCADE ON DELETE SET NULL;



ALTER TABLE ONLY "public"."PlatformInvoice"
    ADD CONSTRAINT "PlatformInvoice_returnRequestId_fkey" FOREIGN KEY ("returnRequestId") REFERENCES "public"."ReturnRequest"("id") ON UPDATE CASCADE ON DELETE SET NULL;



ALTER TABLE ONLY "public"."PlatformInvoice"
    ADD CONSTRAINT "PlatformInvoice_sellerId_fkey" FOREIGN KEY ("sellerId") REFERENCES "public"."SellerProfile"("id") ON UPDATE CASCADE ON DELETE SET NULL;



ALTER TABLE ONLY "public"."ProductImage"
    ADD CONSTRAINT "ProductImage_productId_fkey" FOREIGN KEY ("productId") REFERENCES "public"."Product"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."ProductSlugHistory"
    ADD CONSTRAINT "ProductSlugHistory_productId_fkey" FOREIGN KEY ("productId") REFERENCES "public"."Product"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."ProductVariant"
    ADD CONSTRAINT "ProductVariant_productId_fkey" FOREIGN KEY ("productId") REFERENCES "public"."Product"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."Product"
    ADD CONSTRAINT "Product_categoryId_fkey" FOREIGN KEY ("categoryId") REFERENCES "public"."Category"("id") ON UPDATE CASCADE ON DELETE RESTRICT;



ALTER TABLE ONLY "public"."Product"
    ADD CONSTRAINT "Product_sellerId_fkey" FOREIGN KEY ("sellerId") REFERENCES "public"."SellerProfile"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."Product"
    ADD CONSTRAINT "Product_shippingGroupId_fkey" FOREIGN KEY ("shippingGroupId") REFERENCES "public"."SellerShippingGroup"("id") ON UPDATE CASCADE ON DELETE SET NULL;



ALTER TABLE ONLY "public"."RectificationRequest"
    ADD CONSTRAINT "RectificationRequest_invoiceRecipientId_fkey" FOREIGN KEY ("invoiceRecipientId") REFERENCES "public"."InvoiceRecipient"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."Refund"
    ADD CONSTRAINT "Refund_orderItemId_fkey" FOREIGN KEY ("orderItemId") REFERENCES "public"."OrderItem"("id") ON UPDATE CASCADE ON DELETE SET NULL;



ALTER TABLE ONLY "public"."Refund"
    ADD CONSTRAINT "Refund_paymentId_fkey" FOREIGN KEY ("paymentId") REFERENCES "public"."Payment"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."ReturnItem"
    ADD CONSTRAINT "ReturnItem_orderItemId_fkey" FOREIGN KEY ("orderItemId") REFERENCES "public"."OrderItem"("id") ON UPDATE CASCADE ON DELETE RESTRICT;



ALTER TABLE ONLY "public"."ReturnItem"
    ADD CONSTRAINT "ReturnItem_returnRequestId_fkey" FOREIGN KEY ("returnRequestId") REFERENCES "public"."ReturnRequest"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."ReturnRequest"
    ADD CONSTRAINT "ReturnRequest_buyerId_fkey" FOREIGN KEY ("buyerId") REFERENCES "public"."User"("id") ON UPDATE CASCADE ON DELETE RESTRICT;



ALTER TABLE ONLY "public"."ReturnRequest"
    ADD CONSTRAINT "ReturnRequest_orderId_fkey" FOREIGN KEY ("orderId") REFERENCES "public"."Order"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."ReturnRequest"
    ADD CONSTRAINT "ReturnRequest_sellerId_fkey" FOREIGN KEY ("sellerId") REFERENCES "public"."SellerProfile"("id") ON UPDATE CASCADE ON DELETE RESTRICT;



ALTER TABLE ONLY "public"."Review"
    ADD CONSTRAINT "Review_orderId_fkey" FOREIGN KEY ("orderId") REFERENCES "public"."Order"("id") ON UPDATE CASCADE ON DELETE SET NULL;



ALTER TABLE ONLY "public"."Review"
    ADD CONSTRAINT "Review_productId_fkey" FOREIGN KEY ("productId") REFERENCES "public"."Product"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."Review"
    ADD CONSTRAINT "Review_userId_fkey" FOREIGN KEY ("userId") REFERENCES "public"."User"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."SearchQuery"
    ADD CONSTRAINT "SearchQuery_userId_fkey" FOREIGN KEY ("userId") REFERENCES "public"."User"("id") ON UPDATE CASCADE ON DELETE SET NULL;



ALTER TABLE ONLY "public"."SellerDebt"
    ADD CONSTRAINT "SellerDebt_sellerId_fkey" FOREIGN KEY ("sellerId") REFERENCES "public"."SellerProfile"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."SellerProfile"
    ADD CONSTRAINT "SellerProfile_userId_fkey" FOREIGN KEY ("userId") REFERENCES "public"."User"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."SellerSaleInvoice"
    ADD CONSTRAINT "SellerSaleInvoice_buyerId_fkey" FOREIGN KEY ("buyerId") REFERENCES "public"."User"("id") ON UPDATE CASCADE ON DELETE RESTRICT;



ALTER TABLE ONLY "public"."SellerSaleInvoice"
    ADD CONSTRAINT "SellerSaleInvoice_orderId_fkey" FOREIGN KEY ("orderId") REFERENCES "public"."Order"("id") ON UPDATE CASCADE ON DELETE RESTRICT;



ALTER TABLE ONLY "public"."SellerSaleInvoice"
    ADD CONSTRAINT "SellerSaleInvoice_rectifiesId_fkey" FOREIGN KEY ("rectifiesId") REFERENCES "public"."SellerSaleInvoice"("id") ON UPDATE CASCADE ON DELETE SET NULL;



ALTER TABLE ONLY "public"."SellerSaleInvoice"
    ADD CONSTRAINT "SellerSaleInvoice_returnRequestId_fkey" FOREIGN KEY ("returnRequestId") REFERENCES "public"."ReturnRequest"("id") ON UPDATE CASCADE ON DELETE SET NULL;



ALTER TABLE ONLY "public"."SellerSaleInvoice"
    ADD CONSTRAINT "SellerSaleInvoice_sellerId_fkey" FOREIGN KEY ("sellerId") REFERENCES "public"."SellerProfile"("id") ON UPDATE CASCADE ON DELETE RESTRICT;



ALTER TABLE ONLY "public"."SellerShippingComment"
    ADD CONSTRAINT "SellerShippingComment_authorId_fkey" FOREIGN KEY ("authorId") REFERENCES "public"."User"("id") ON UPDATE CASCADE ON DELETE SET NULL;



ALTER TABLE ONLY "public"."SellerShippingComment"
    ADD CONSTRAINT "SellerShippingComment_sellerId_fkey" FOREIGN KEY ("sellerId") REFERENCES "public"."SellerProfile"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."SellerShippingGroup"
    ADD CONSTRAINT "SellerShippingGroup_sellerId_fkey" FOREIGN KEY ("sellerId") REFERENCES "public"."SellerProfile"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."SellerShippingMethod"
    ADD CONSTRAINT "SellerShippingMethod_sellerId_fkey" FOREIGN KEY ("sellerId") REFERENCES "public"."SellerProfile"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."SellerShippingRate"
    ADD CONSTRAINT "SellerShippingRate_groupId_fkey" FOREIGN KEY ("groupId") REFERENCES "public"."SellerShippingGroup"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."SellerShippingRate"
    ADD CONSTRAINT "SellerShippingRate_methodId_fkey" FOREIGN KEY ("methodId") REFERENCES "public"."SellerShippingMethod"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."SellerStoreEvent"
    ADD CONSTRAINT "SellerStoreEvent_productId_fkey" FOREIGN KEY ("productId") REFERENCES "public"."Product"("id") ON UPDATE CASCADE ON DELETE SET NULL;



ALTER TABLE ONLY "public"."SellerStoreEvent"
    ADD CONSTRAINT "SellerStoreEvent_sellerId_fkey" FOREIGN KEY ("sellerId") REFERENCES "public"."SellerProfile"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."SellerStoreLink"
    ADD CONSTRAINT "SellerStoreLink_sellerId_fkey" FOREIGN KEY ("sellerId") REFERENCES "public"."SellerProfile"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."SellerSubscriptionPayment"
    ADD CONSTRAINT "SellerSubscriptionPayment_sellerId_fkey" FOREIGN KEY ("sellerId") REFERENCES "public"."SellerProfile"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."SellerSubscriptionPayment"
    ADD CONSTRAINT "SellerSubscriptionPayment_supporterUserId_fkey" FOREIGN KEY ("supporterUserId") REFERENCES "public"."User"("id") ON UPDATE CASCADE ON DELETE SET NULL;



ALTER TABLE ONLY "public"."ServiceRequestContact"
    ADD CONSTRAINT "ServiceRequestContact_requestId_fkey" FOREIGN KEY ("requestId") REFERENCES "public"."ServiceRequest"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."ServiceRequestContact"
    ADD CONSTRAINT "ServiceRequestContact_sellerId_fkey" FOREIGN KEY ("sellerId") REFERENCES "public"."SellerProfile"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."ServiceRequest"
    ADD CONSTRAINT "ServiceRequest_authorId_fkey" FOREIGN KEY ("authorId") REFERENCES "public"."User"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."SessionBridgeToken"
    ADD CONSTRAINT "SessionBridgeToken_userId_fkey" FOREIGN KEY ("userId") REFERENCES "public"."User"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."Shipment"
    ADD CONSTRAINT "Shipment_orderId_fkey" FOREIGN KEY ("orderId") REFERENCES "public"."Order"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."Shipment"
    ADD CONSTRAINT "Shipment_sellerId_fkey" FOREIGN KEY ("sellerId") REFERENCES "public"."SellerProfile"("id") ON UPDATE CASCADE ON DELETE RESTRICT;



ALTER TABLE ONLY "public"."Shipment"
    ADD CONSTRAINT "Shipment_sellerShippingMethodId_fkey" FOREIGN KEY ("sellerShippingMethodId") REFERENCES "public"."SellerShippingMethod"("id") ON UPDATE CASCADE ON DELETE SET NULL;



ALTER TABLE ONLY "public"."SupporterSubscription"
    ADD CONSTRAINT "SupporterSubscription_userId_fkey" FOREIGN KEY ("userId") REFERENCES "public"."User"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."TaxProfile"
    ADD CONSTRAINT "TaxProfile_userId_fkey" FOREIGN KEY ("userId") REFERENCES "public"."User"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."TwoFactorBackupCode"
    ADD CONSTRAINT "TwoFactorBackupCode_userId_fkey" FOREIGN KEY ("userId") REFERENCES "public"."User"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."VerifactuRecord"
    ADD CONSTRAINT "VerifactuRecord_invoiceId_fkey" FOREIGN KEY ("invoiceId") REFERENCES "public"."SellerSaleInvoice"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."WishlistItem"
    ADD CONSTRAINT "WishlistItem_productId_fkey" FOREIGN KEY ("productId") REFERENCES "public"."Product"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."WishlistItem"
    ADD CONSTRAINT "WishlistItem_wishlistId_fkey" FOREIGN KEY ("wishlistId") REFERENCES "public"."Wishlist"("id") ON UPDATE CASCADE ON DELETE CASCADE;



ALTER TABLE ONLY "public"."Wishlist"
    ADD CONSTRAINT "Wishlist_userId_fkey" FOREIGN KEY ("userId") REFERENCES "public"."User"("id") ON UPDATE CASCADE ON DELETE CASCADE;





ALTER PUBLICATION "supabase_realtime" OWNER TO "postgres";


REVOKE USAGE ON SCHEMA "public" FROM PUBLIC;




































































































































































































