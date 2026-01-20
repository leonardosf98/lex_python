from pydantic import BaseModel


class Appointment(BaseModel):
    date: str
    time: str
    appointment_type: str
