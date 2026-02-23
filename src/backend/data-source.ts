import { config } from "dotenv";
import { join } from "path";
import { DataSource } from "typeorm";

config({ path: join(__dirname, "..", "..", ".env") });

const options: any = {
  type: "postgres",
  entities: ["src/**/*.entity.{ts,js}"],
  migrations: ["./migrations/*.{ts,js}"],
  synchronize: false,
};

if (process.env.DATABASE_URL) {
  options.url = process.env.DATABASE_URL;
} else {
  options.host = process.env.DB_HOST;
  options.port = parseInt(process.env.DB_PORT || "5432", 10);
  options.username = process.env.POSTGRES_USER || "";
  options.password = process.env.POSTGRES_PASSWORD || "";
  options.database = process.env.POSTGRES_DB || "postgres";
}

export default new DataSource(options);
