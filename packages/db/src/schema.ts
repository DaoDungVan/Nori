// The only hand-edited schema file.
import { sql } from 'drizzle-orm'
import {
  boolean,
  check,
  index,
  integer,
  pgEnum,
  pgTable,
  primaryKey,
  real,
  text,
  timestamp,
  uuid,
} from 'drizzle-orm/pg-core'

const id = () => uuid('id').primaryKey().defaultRandom()
const moment = (name: string) => timestamp(name, { withTimezone: true })
const createdAt = () => moment('created_at').notNull().defaultNow()
const updatedAt = () =>
  moment('updated_at')
    .notNull()
    .defaultNow()
    .$onUpdate(() => new Date())

// --- Accounts (shape required by Better Auth) ---

export const user = pgTable('user', {
  id: id(),
  name: text('name').notNull(),
  email: text('email').notNull().unique(),
  emailVerified: boolean('email_verified').notNull().default(false),
  image: text('image'),
  createdAt: createdAt(),
  updatedAt: updatedAt(),
})

const ownerId = () =>
  uuid('user_id')
    .notNull()
    .references(() => user.id, { onDelete: 'cascade' })

export const session = pgTable(
  'session',
  {
    id: id(),
    userId: ownerId(),
    token: text('token').notNull().unique(),
    expiresAt: moment('expires_at').notNull(),
    ipAddress: text('ip_address'),
    userAgent: text('user_agent'),
    createdAt: createdAt(),
    updatedAt: updatedAt(),
  },
  (table) => [index('session_user_idx').on(table.userId)],
)

export const account = pgTable(
  'account',
  {
    id: id(),
    userId: ownerId(),
    accountId: text('account_id').notNull(),
    providerId: text('provider_id').notNull(),
    accessToken: text('access_token'),
    refreshToken: text('refresh_token'),
    idToken: text('id_token'),
    accessTokenExpiresAt: moment('access_token_expires_at'),
    refreshTokenExpiresAt: moment('refresh_token_expires_at'),
    scope: text('scope'),
    /** Password hash for email sign-in; never the password itself. */
    password: text('password'),
    createdAt: createdAt(),
    updatedAt: updatedAt(),
  },
  (table) => [index('account_user_idx').on(table.userId)],
)

export const verification = pgTable(
  'verification',
  {
    id: id(),
    identifier: text('identifier').notNull(),
    value: text('value').notNull(),
    expiresAt: moment('expires_at').notNull(),
    createdAt: createdAt(),
    updatedAt: updatedAt(),
  },
  (table) => [index('verification_identifier_idx').on(table.identifier)],
)

// --- Health records. Every row has an owner. ---

export const mealType = pgEnum('meal_type', ['breakfast', 'lunch', 'dinner', 'snack'])

export const mealLog = pgTable(
  'meal_log',
  {
    id: id(),
    userId: ownerId(),
    mealType: mealType('meal_type').notNull(),
    name: text('name').notNull(),
    /** Entered by the user; an estimate. */
    caloriesKcal: integer('calories_kcal').notNull(),
    eatenAt: moment('eaten_at').notNull(),
    note: text('note'),
    createdAt: createdAt(),
    updatedAt: updatedAt(),
  },
  (table) => [
    index('meal_log_user_time_idx').on(table.userId, table.eatenAt),
    check('meal_log_calories_check', sql`${table.caloriesKcal} between 0 and 10000`),
  ],
)

/** One small picture of a meal, as base64. It goes when the meal goes. */
export const mealPhoto = pgTable(
  'meal_photo',
  {
    mealId: uuid('meal_id')
      .primaryKey()
      .references(() => mealLog.id, { onDelete: 'cascade' }),
    userId: ownerId(),
    imageBase64: text('image_base64').notNull(),
    createdAt: createdAt(),
    updatedAt: updatedAt(),
  },
  (table) => [
    index('meal_photo_user_idx').on(table.userId),
    // PHOTO_MAX_LENGTH in packages/shared.
    check('meal_photo_size_check', sql`char_length(${table.imageBase64}) <= 2800000`),
  ],
)

/** What the app keeps for an account, one row per kind. Shapes: packages/shared. */
export const userSetting = pgTable(
  'user_setting',
  {
    userId: ownerId(),
    key: text('key').notNull(),
    /** JSON text. */
    value: text('value').notNull(),
    createdAt: createdAt(),
    updatedAt: updatedAt(),
  },
  (table) => [
    primaryKey({ columns: [table.userId, table.key] }),
    check('user_setting_size_check', sql`char_length(${table.value}) <= 2900000`),
  ],
)

export const muscleGroup = pgEnum('muscle_group', [
  'chest',
  'back',
  'shoulders',
  'arms',
  'core',
  'glutes',
  'legs',
])

export const exerciseLog = pgTable(
  'exercise_log',
  {
    id: id(),
    userId: ownerId(),
    activity: text('activity').notNull(),
    durationMinutes: integer('duration_minutes').notNull(),
    /** Optional estimate. */
    caloriesBurnedKcal: integer('calories_burned_kcal'),
    performedAt: moment('performed_at').notNull(),
    /** Picked by the user; empty when none was picked. */
    muscleGroups: muscleGroup('muscle_groups').array().notNull().default([]),
    note: text('note'),
    createdAt: createdAt(),
    updatedAt: updatedAt(),
  },
  (table) => [
    index('exercise_log_user_time_idx').on(table.userId, table.performedAt),
    check('exercise_log_duration_check', sql`${table.durationMinutes} between 1 and 1440`),
    check('exercise_log_calories_check', sql`${table.caloriesBurnedKcal} between 0 and 10000`),
  ],
)

/** One daily intake target per user. Limits: docs/PRODUCT.md. */
export const nutritionGoal = pgTable(
  'nutrition_goal',
  {
    userId: ownerId().primaryKey(),
    dailyCalorieTargetKcal: integer('daily_calorie_target_kcal').notNull(),
    /** When the user confirmed that a deficit target is suitable for them. */
    eligibilityConfirmedAt: moment('eligibility_confirmed_at').notNull(),
    createdAt: createdAt(),
    updatedAt: updatedAt(),
  },
  (table) => [
    check(
      'nutrition_goal_target_check',
      sql`${table.dailyCalorieTargetKcal} between 1200 and 6000`,
    ),
  ],
)

export const sex = pgEnum('sex', ['female', 'male'])
export const activityLevel = pgEnum('activity_level', [
  'mostly_sitting',
  'on_feet',
  'physical_work',
])

/** Body measurements of a user, for energy estimates. */
export const bodyProfile = pgTable(
  'body_profile',
  {
    userId: ownerId().primaryKey(),
    heightCm: integer('height_cm').notNull(),
    weightKg: real('weight_kg').notNull(),
    birthYear: integer('birth_year').notNull(),
    sex: sex('sex').notNull(),
    activityLevel: activityLevel('activity_level').notNull(),
    createdAt: createdAt(),
    updatedAt: updatedAt(),
  },
  (table) => [
    check('body_profile_height_check', sql`${table.heightCm} between 100 and 250`),
    check('body_profile_weight_check', sql`${table.weightKg} between 25 and 300`),
  ],
)

export const moodLog = pgTable(
  'mood_log',
  {
    id: id(),
    userId: ownerId(),
    /** 1 is very bad, 5 very good. */
    mood: integer('mood').notNull(),
    loggedAt: moment('logged_at').notNull(),
    note: text('note'),
    createdAt: createdAt(),
    updatedAt: updatedAt(),
  },
  (table) => [
    index('mood_log_user_time_idx').on(table.userId, table.loggedAt),
    check('mood_log_mood_check', sql`${table.mood} between 1 and 5`),
  ],
)

export const sleepLog = pgTable(
  'sleep_log',
  {
    id: id(),
    userId: ownerId(),
    bedAt: moment('bed_at').notNull(),
    wokeAt: moment('woke_at').notNull(),
    quality: integer('quality').notNull(),
    createdAt: createdAt(),
    updatedAt: updatedAt(),
  },
  (table) => [
    index('sleep_log_user_time_idx').on(table.userId, table.wokeAt),
    check('sleep_log_quality_check', sql`${table.quality} between 1 and 5`),
    check('sleep_log_order_check', sql`${table.wokeAt} > ${table.bedAt}`),
  ],
)
