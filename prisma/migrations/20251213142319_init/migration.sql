-- CreateEnum
CREATE TYPE "Role" AS ENUM ('MEDIC', 'ASISTENT', 'REGISTRATOR');

-- CreateEnum
CREATE TYPE "Administrator" AS ENUM ('YES', 'NO');

-- CreateEnum
CREATE TYPE "TypeResults" AS ENUM ('TEXT', 'NUMBER');

-- CreateEnum
CREATE TYPE "UmAge" AS ENUM ('YEARS', 'MONTHS', 'DAYS');

-- CreateEnum
CREATE TYPE "Sex" AS ENUM ('MALE', 'FEMALE');

-- CreateTable
CREATE TABLE "Pacients" (
    "id" SERIAL NOT NULL,
    "first_name" TEXT NOT NULL,
    "last_name" TEXT NOT NULL,
    "cnp" TEXT NOT NULL,
    "date_of_birth" TIMESTAMP(3) NOT NULL,
    "place_of_birth" TEXT,
    "phone_number" TEXT,
    "email" TEXT,
    "domicile" TEXT,
    "createdAt" TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMPTZ NOT NULL,

    CONSTRAINT "Pacients_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Lab_requests" (
    "id" SERIAL NOT NULL,
    "rcode" TEXT NOT NULL,
    "patient_id" INTEGER NOT NULL,
    "requested_id" INTEGER NOT NULL,
    "medic" TEXT NOT NULL,
    "diagnostic" TEXT NOT NULL,
    "payment_type" INTEGER,
    "description" TEXT,
    "deleted_date" TIMESTAMP(3),
    "deleted_id" INTEGER,
    "verified" BOOLEAN NOT NULL DEFAULT false,
    "verified_id" INTEGER,
    "createdAt" TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMPTZ NOT NULL,

    CONSTRAINT "Lab_requests_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Investigations" (
    "id" SERIAL NOT NULL,
    "machinesId" INTEGER NOT NULL,
    "name" TEXT NOT NULL,
    "code" TEXT NOT NULL,
    "cas_name" TEXT,
    "cas_code" TEXT,
    "active" BOOLEAN NOT NULL DEFAULT true,
    "printable" BOOLEAN NOT NULL DEFAULT true,
    "work_method" TEXT,
    "is_renar" BOOLEAN,
    "export_cas" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMPTZ NOT NULL,

    CONSTRAINT "Investigations_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Refs" (
    "id" SERIAL NOT NULL,
    "investigation_id" INTEGER NOT NULL,
    "name" TEXT NOT NULL,
    "code" TEXT NOT NULL,
    "type" "TypeResults" NOT NULL,
    "active" BOOLEAN NOT NULL DEFAULT true,
    "printable" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMPTZ NOT NULL,

    CONSTRAINT "Refs_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Machines" (
    "id" SERIAL NOT NULL,
    "domain_id" INTEGER NOT NULL,
    "lab_id" INTEGER,
    "name" TEXT NOT NULL,
    "method" TEXT,
    "active" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMPTZ NOT NULL,

    CONSTRAINT "Machines_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Normal_values" (
    "id" SERIAL NOT NULL,
    "ref_id" INTEGER NOT NULL,
    "um" "UmAge" NOT NULL,
    "sex" "Sex" NOT NULL,
    "age_from" INTEGER NOT NULL,
    "age_to" INTEGER NOT NULL,
    "min" TEXT,
    "max" TEXT,
    "createdAt" TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMPTZ NOT NULL,

    CONSTRAINT "Normal_values_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Users" (
    "id" SERIAL NOT NULL,
    "email" TEXT NOT NULL,
    "password" TEXT NOT NULL,
    "employee_name" TEXT NOT NULL,
    "roles" "Role"[] DEFAULT ARRAY[]::"Role"[],
    "sections" TEXT[],
    "lab_function" TEXT NOT NULL,
    "administrator" BOOLEAN NOT NULL DEFAULT false,
    "parafa" TEXT,
    "parafa_img" TEXT,
    "createdAt" TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMPTZ NOT NULL,

    CONSTRAINT "Users_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Results" (
    "id" SERIAL NOT NULL,
    "request_id" INTEGER NOT NULL,
    "investigation_id" INTEGER NOT NULL,
    "ref_id" INTEGER NOT NULL,
    "result" TEXT NOT NULL,
    "validated" BOOLEAN NOT NULL DEFAULT false,
    "validatedId" INTEGER,
    "validated_date" TIMESTAMP(3),
    "createdAt" TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMPTZ NOT NULL,

    CONSTRAINT "Results_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Conform" (
    "id" SERIAL NOT NULL,
    "lab_request_id" INTEGER NOT NULL,
    "domain_id" INTEGER NOT NULL,
    "isConform" BOOLEAN NOT NULL DEFAULT true,
    "notConform" TEXT,
    "arrival_date" TIMESTAMP(3) NOT NULL,
    "createdAt" TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMPTZ NOT NULL,

    CONSTRAINT "Conform_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Domain" (
    "id" SERIAL NOT NULL,
    "name" TEXT NOT NULL,
    "id_laboratory" INTEGER,
    "createdAt" TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMPTZ NOT NULL,

    CONSTRAINT "Domain_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "Pacients_cnp_key" ON "Pacients"("cnp");

-- CreateIndex
CREATE UNIQUE INDEX "Users_email_key" ON "Users"("email");

-- AddForeignKey
ALTER TABLE "Lab_requests" ADD CONSTRAINT "Lab_requests_patient_id_fkey" FOREIGN KEY ("patient_id") REFERENCES "Pacients"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Lab_requests" ADD CONSTRAINT "Lab_requests_requested_id_fkey" FOREIGN KEY ("requested_id") REFERENCES "Users"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Investigations" ADD CONSTRAINT "Investigations_machinesId_fkey" FOREIGN KEY ("machinesId") REFERENCES "Machines"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Refs" ADD CONSTRAINT "Refs_investigation_id_fkey" FOREIGN KEY ("investigation_id") REFERENCES "Investigations"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Machines" ADD CONSTRAINT "Machines_domain_id_fkey" FOREIGN KEY ("domain_id") REFERENCES "Domain"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Normal_values" ADD CONSTRAINT "Normal_values_ref_id_fkey" FOREIGN KEY ("ref_id") REFERENCES "Refs"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Results" ADD CONSTRAINT "Results_investigation_id_fkey" FOREIGN KEY ("investigation_id") REFERENCES "Investigations"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Results" ADD CONSTRAINT "Results_ref_id_fkey" FOREIGN KEY ("ref_id") REFERENCES "Refs"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Conform" ADD CONSTRAINT "Conform_lab_request_id_fkey" FOREIGN KEY ("lab_request_id") REFERENCES "Lab_requests"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Conform" ADD CONSTRAINT "Conform_domain_id_fkey" FOREIGN KEY ("domain_id") REFERENCES "Domain"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
