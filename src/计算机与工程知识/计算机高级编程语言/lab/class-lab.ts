class Counter {
    count: number = 0
    increase() {
        this.count += 1
    }
    reset(): void {
        this.count = 0
    }
}

class AdvancedCounter extends Counter {
    increase(): void {
        this.count += 2
    }
}

const a = new AdvancedCounter();

console.log(a.increase === AdvancedCounter.prototype.increase)
console.log(a.reset === Counter.prototype.reset)

console.log(a instanceof Counter)


const b: Required<Counter> | null = null
