import { ConfigService } from "@nestjs/config";
import type { TypeOrmModuleOptions } from "@nestjs/typeorm";
import { join } from "path";

export const typeOrmConfig = (
  configService: ConfigService
): TypeOrmModuleOptions => {
  const resolveString = (
    primaryKey: string,
    fallbackKey: string,
    defaultValue: string
  ): string =>
    configService.get<string>(primaryKey) ??
    configService.get<string>(fallbackKey) ??
    defaultValue;

  const databaseUrl = configService.get<string>("DATABASE_URL");
  if (databaseUrl) {
    return {
      type: "postgres",
      url: databaseUrl,
      entities: [join(__dirname, "..", "**", "*.entity.{js,ts}")],
      synchronize: false,
      logging: false,
    };
  }

  const host = resolveString("POSTGRES_BACKEND_HOST", "DB_HOST", "localhost");
  const port = Number.parseInt(resolveString("DB_PORT", "5432", "5432"), 10);
  const username = resolveString("POSTGRES_BACKEND_USER", "POSTGRES_USER", "");
  const password = resolveString(
    "POSTGRES_BACKEND_PASSWORD",
    "POSTGRES_PASSWORD",
    ""
  );
  const database = resolveString(
    "POSTGRES_BACKEND_DB",
    "POSTGRES_DB",
    "postgres"
  );

  return {
    type: "postgres",
    host,
    port,
    username,
    password,
    database,
    entities: [join(__dirname, "..", "**", "*.entity.{js,ts}")],
    synchronize: false,
    logging: false,
  };
};
