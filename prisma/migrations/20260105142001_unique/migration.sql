/*
  Warnings:

  - A unique constraint covering the columns `[rcode]` on the table `Lab_requests` will be added. If there are existing duplicate values, this will fail.

*/
-- CreateIndex
CREATE UNIQUE INDEX "Lab_requests_rcode_key" ON "Lab_requests"("rcode");
