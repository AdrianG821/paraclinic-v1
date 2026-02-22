import { Injectable } from '@nestjs/common'
import { Prisma } from '@prisma/client'
import { PrismaService } from 'prisma/prisma.service'
import { ConflictException } from '@nestjs/common'
import { NotFoundException } from '@nestjs/common'
import { TypeResults } from '@prisma/client'

type CreateRefs = {
    investigation_id: number
    name: string
    code: string
    type: TypeResults
    active: boolean
    printable: boolean
}

@Injectable()
export class RefsService {
    constructor(private readonly prisma: PrismaService) {}

    async createRef(params: CreateRefs) {
        const { investigation_id , name , code , type , active , printable } = params

        const items = await this.prisma.prisma.refs.create({
            data: { investigation_id , name , code , type , active , printable },
            select: {id: true , investigation_id: true , name: true , code: true, type: true , active: true , printable: true }
        })
        return items
    }

    async getRefsById(id: number) {
        const items = await this.prisma.prisma.refs.findMany({
            where: { investigation_id: id },
            select: { id: true , investigation_id: true , name: true , code: true, type: true , active: true , printable: true }
        })

        return items
    }

    async getRef(id: number) {
        const items = await this.prisma.prisma.refs.findUnique({
            where: { id },
            select: { id: true , investigation_id: true , name: true , code: true, type: true , active: true , printable: true }
        })

        return items
    }

    async patchRef(id: number , params: CreateRefs) {
        const { name , code , type , active , printable } = params

        const items = await this.prisma.prisma.refs.update({
            where: {id},
            data: { name , code , type , active , printable }
        })
        return items
    }

    
}