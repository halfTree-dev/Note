const obj = {
    color: "red",
    count: 67,
    handler: (val: number) => {
        return val + 1
    }
}

interface IObj1 {
    color: string,
    count: number,
    handler: (val: number) => number
}
const instance: IObj1 = obj

interface IObj2 {
    color: string
}
const instance2: IObj2 = obj

interface IObj3 {
    color: string,
    alive: boolean
}
const instance3: IObj3 = obj

interface IObj4 {
    handler: (val: number | string) => number
}
const instance4: IObj4 = obj