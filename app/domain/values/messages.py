from dataclasses import dataclass
from domain.exceptions.message import TextTooLongException
from domain.values.base import BaseValueObject

@dataclass(frozen = True)
class Text(BaseValueObject):
    value: str

    def validate(self):
        if len(self.value) > 300:
            raise TextTooLongException(self.value)