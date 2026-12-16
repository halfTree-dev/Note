let val5: unknown
console.log(`val = ${val5}, type = ${typeof val5}`)

// 全部合法
val5 = 42
val5 = "Hello"
val5 = { "key": 114 }
console.log(`val = ${val5}, type = ${typeof val5}`)


type Shape = "circle" | "square"
function checkShape(shape: Shape) {
    switch (shape) {
        case "circle":
            console.log("It's circle")
            break
        case "square":
            console.log("It's square")
            break
        default:
            const result: never = shape
            break
    }
}

let test: any = 10086
const victim: string = test

function returnAdd1(a: number): number {
    return a + 1
}
void returnAdd1(5)

type Handler = (arg: string) => string
const handler: Handler = (arg: string | number) => {
    return `Wrapped: ${arg}`
}