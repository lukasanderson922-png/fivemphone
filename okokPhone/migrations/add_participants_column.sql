-- Migration: Add participants column to okokphone_chats table
-- This migration adds the participants column needed for the okokphone messaging system

ALTER TABLE `okokphone_chats` 
ADD COLUMN `participants` longtext DEFAULT NULL AFTER `timestamp`;
