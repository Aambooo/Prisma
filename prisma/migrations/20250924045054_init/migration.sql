-- CreateTable
CREATE TABLE "Player" (
    "player_id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "player_name" TEXT NOT NULL,
    "team_id" INTEGER,
    "region" TEXT,
    CONSTRAINT "Player_team_id_fkey" FOREIGN KEY ("team_id") REFERENCES "Team" ("team_id") ON DELETE SET NULL ON UPDATE CASCADE
);

-- CreateTable
CREATE TABLE "Match" (
    "match_id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "match_date" DATETIME NOT NULL,
    "game_mode" TEXT NOT NULL,
    "map_name" TEXT NOT NULL
);

-- CreateTable
CREATE TABLE "PlayerStat" (
    "stat_id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "kills" INTEGER NOT NULL,
    "deaths" INTEGER NOT NULL,
    "damage" INTEGER NOT NULL,
    "rank_points" INTEGER NOT NULL,
    "player_id" INTEGER NOT NULL,
    "match_id" INTEGER NOT NULL,
    CONSTRAINT "PlayerStat_player_id_fkey" FOREIGN KEY ("player_id") REFERENCES "Player" ("player_id") ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT "PlayerStat_match_id_fkey" FOREIGN KEY ("match_id") REFERENCES "Match" ("match_id") ON DELETE RESTRICT ON UPDATE CASCADE
);

-- CreateTable
CREATE TABLE "Team" (
    "team_id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "team_name" TEXT NOT NULL,
    "sponsor" TEXT,
    "formation_date" DATETIME
);

-- CreateTable
CREATE TABLE "Client" (
    "client_id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "client_name" TEXT NOT NULL,
    "client_type" TEXT NOT NULL
);

-- CreateTable
CREATE TABLE "Subscription" (
    "subscription_id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "plan_type" TEXT NOT NULL,
    "monthly_fee" REAL NOT NULL,
    "start_date" DATETIME NOT NULL,
    "client_id" INTEGER NOT NULL,
    CONSTRAINT "Subscription_client_id_fkey" FOREIGN KEY ("client_id") REFERENCES "Client" ("client_id") ON DELETE RESTRICT ON UPDATE CASCADE
);

-- CreateTable
CREATE TABLE "AnalyticsReport" (
    "report_id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "report_type" TEXT NOT NULL,
    "generated_date" DATETIME NOT NULL,
    "client_id" INTEGER NOT NULL,
    CONSTRAINT "AnalyticsReport_client_id_fkey" FOREIGN KEY ("client_id") REFERENCES "Client" ("client_id") ON DELETE RESTRICT ON UPDATE CASCADE
);

-- CreateTable
CREATE TABLE "PubgApi" (
    "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "api_key" TEXT NOT NULL,
    "last_updated" DATETIME NOT NULL,
    "data_source" TEXT NOT NULL
);

-- CreateTable
CREATE TABLE "_MatchToPlayer" (
    "A" INTEGER NOT NULL,
    "B" INTEGER NOT NULL,
    CONSTRAINT "_MatchToPlayer_A_fkey" FOREIGN KEY ("A") REFERENCES "Match" ("match_id") ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT "_MatchToPlayer_B_fkey" FOREIGN KEY ("B") REFERENCES "Player" ("player_id") ON DELETE CASCADE ON UPDATE CASCADE
);

-- CreateIndex
CREATE UNIQUE INDEX "_MatchToPlayer_AB_unique" ON "_MatchToPlayer"("A", "B");

-- CreateIndex
CREATE INDEX "_MatchToPlayer_B_index" ON "_MatchToPlayer"("B");
