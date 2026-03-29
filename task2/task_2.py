class Transport:
    def __init__(self, name, speed):
        self.name = name
        self.speed = speed

    def move(self):
        print(f"{self.name} движется со скоростью {self.speed} км/ч")

    def info(self):
        print(f"Транспорт: {self.name}, скорость: {self.speed} км/ч")


class Car(Transport):
    def __init__(self, name, speed, fuel):
        super().__init__(name, speed)
        self.fuel = fuel

    def move(self):
        if self.fuel > 0:
            self.fuel -= 1
            print(f"{self.name} едет. Осталось топлива: {self.fuel}")
        else:
            print(f"{self.name} не может ехать — нет топлива")

    def refuel(self, amount):
        self.fuel += amount
        print(f"{self.name} заправлен. Топливо: {self.fuel}")

    def info(self):
        print(f"Автомобиль: {self.name}, скорость: {self.speed} км/ч, топливо: {self.fuel}")


transport = Transport("Велосипед", 15)
car = Car("Toyota", 120, 3)

print("Базовый класс:")
transport.info()
transport.move()

print("\nПроизводный класс:")
car.info()
car.move()
car.move()
car.move()
car.move()
car.refuel(5)
car.move()