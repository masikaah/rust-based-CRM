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
    company TEXT NOT NULL DEFAULT '',
    email TEXT NOT NULL UNIQUE DEFAULT '',
    phone TEXT NOT NULL DEFAULT '',
    notes TEXT NOT NULL DEFAULT '',
    created_at TIMESTAMPPZ NOT NULL DEFAULT NOW()
)

--money on the way
CREATE TABLE deals (
    id BIGSERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    customer_id BIGINT REFFERENCE customers(id) ON DELETE SET NULL,
    amount DOUBLE PRECISION NOT NULL DEFAULT 0 CHECK ( amount >=0),
    stage  TEXT NOT NULL DEFAULT 'New'
       check (STAGE IN ('NEW', 'QUALIFIED', 'PROPOSAL', 'NEGTIATION', 'LOST', 'WON')),
    expected_close DATE,
    created_at TIMESTAMPPZ NOT NULL DEFAULT NOW()
)

-- CALLS, EMAIL, MEETINGS AND TASKS
CREATE TABLE activities (
    id BIGSERIAL PRIMARY KEY,
    titLe TEXT NOT NULL,
    related_to TEXT NOT NULL DEFAULT '',
    activity_type TEXT NOT NULL DEFAULT 'CALL'
       CHECK ( activity_type In ('CALL', 'MEETING', 'EMAIL', 'TASK'))
    due_at TIMESTAMPTZ,
    status TEXT NOT NULL DEFAULT 'PENDING'
    CHECK (status IN ('PENDING', 'COMPLETED')),
    notes TEXT NOT NULL DEFAULT '',
    created_by BIGINT REFERENCES user(id) ON DELETE SET NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
)

CREATE TABLE reports (
    id BIGSERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    date_from DATE NOT NULL,
    date_to DATE NOT NULL,
    format TEXT NOT NULL DEFAULT 'PDF' CHECK (format IN('PDF', 'CSV')),
    created_by BIGINT REFERENCES users(id) ON DELETE SET NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CHECK (date_from<= date_to)
)

-- sorts leads by when they are added
CREATE INDEX idx_leads_created_at ON leads (created_at);

--filtering deals by stage
CREATE INDEX idx_deals_stage ON deals (stage);

--finding a customers deals
CREATE INDEX idx_customers_deals ON customers (id);

--sorting activities by due time
CREATE INDEX idx_activities_due_at ON activities (due_at);
