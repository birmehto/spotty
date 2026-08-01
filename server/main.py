from fastapi import Depends, FastAPI
from pydantic import BaseModel, EmailStr
from sqlalchemy import Column, Integer, String, create_engine
from sqlalchemy.orm import Session, declarative_base, sessionmaker
import bcrypt

# ---------------------------------------------------------------------
# FastAPI
# ---------------------------------------------------------------------

app = FastAPI()

# ---------------------------------------------------------------------
# Database
# ---------------------------------------------------------------------

DATABASE_URL = "postgresql+psycopg://postgres:test1234@localhost:5432/spotty"

engine = create_engine(DATABASE_URL)

SessionLocal = sessionmaker(
    autocommit=False,
    autoflush=False,
    bind=engine,
)

Base = declarative_base()


# ---------------------------------------------------------------------
# Database Model
# ---------------------------------------------------------------------

class User(Base):
    __tablename__ = "users"

    id = Column(Integer, primary_key=True, index=True)
    name = Column(String(100), nullable=False)
    email = Column(String(100), unique=True, nullable=False, index=True)
    password = Column(String(255), nullable=False)


# Create tables
Base.metadata.create_all(bind=engine)


# ---------------------------------------------------------------------
# Dependency
# ---------------------------------------------------------------------

def get_db():
    db = SessionLocal()
    try:
        yield db
    finally:
        db.close()


# ---------------------------------------------------------------------
# Pydantic Models
# ---------------------------------------------------------------------

class SignupRequest(BaseModel):
    name: str
    email: EmailStr
    password: str


class SignupResponse(BaseModel):
    id: int
    name: str
    email: EmailStr
    message: str


# ---------------------------------------------------------------------
# Routes
# ---------------------------------------------------------------------

@app.get("/")
def home():
    return {"message": "FastAPI + PostgreSQL is running 🚀"}


@app.post("/signup", response_model=SignupResponse)
def signup_user(
    body: SignupRequest,
    db: Session = Depends(get_db),
):
    # Check if email already exists
    existing_user = db.query(User).filter(User.email == body.email).first()

    if existing_user:  
        return {
            "message": "Email already exists"
        }

    # Hash password
    hashed_password = bcrypt.hashpw(
        body.password.encode("utf-8"),
        bcrypt.gensalt(),
    ).decode("utf-8")

    # Create user
    user = User(
        name=body.name,
        email=body.email,
        password=hashed_password,
    )

    # Save user
    db.add(user)
    db.commit()
    db.refresh(user)

    return SignupResponse(
        id=user.id,
        name=user.name,
        email=user.email,
        message="User created successfully",
    )