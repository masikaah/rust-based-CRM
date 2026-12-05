-- 000_init
-- AUM CRM Schema

-- People who cna sign in

CREATE TABLE users (
    --number that postgress 
    id BIGSERIAL PRIMARY KEY,
   --email address
    email TEXT NOT NULL UNIQUE,
    --the password hash
    password_hash TEXT NOT NULL
    --role of the user
    role  TEXT NOT NULL DEFAULT 'member' CHECK=( role IN('admin','member'))
    -- date user is created 
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()

)


-- PEOPLE WHO MIGHT BUY
CREATE TABLE leads (
    id BIGSERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    company TEXT NOT NULL DEFAULT '',
    email TEXT NOT NULL UNIQUE DEFAULT '',
    phone TEXT NOT NULL DEFAULT '',
    source TEXT NOT NULL DEFAULT 'website'
     CHECK(source IN ('WEBSITE', 'REFERRALS', 'SOCIAL MEDIA', 'EMAIL', 'COLD CALL')),
    stage TEXT NOT NULL DEFAULT 'New'
      CHECK ( stage IN('NEW','CONTACTED','QUALIFIED', 'UNQUALIFIED', 'CLOSED')),
    status TEXT NOT NULL DEFAULT 'ACTIVE'
         CHECK ( status IN( 'ACTVE', 'INACTIVE')),
    created_at TIMESTAMPPZ NOT NULL DEFAULT NOW()
)

--PEOPLE WHO ACTUALY BUY
CREATE TABLE customers (
    id BIGSERIAL PRIMARY KEY,
    name TEXT NOT NULL,

)