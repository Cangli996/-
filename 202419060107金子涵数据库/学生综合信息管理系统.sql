/*==============================================================*/
/* DBMS name:      Microsoft SQL Server 2008                    */
/* Created on:     2023/6/19 22:18:34                           */
/*==============================================================*/


if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('Teacher') and o.name = 'FK_TEACHER_Ğ­Öú¹ÜÀí_MANGER')
alter table Teacher
   drop constraint FK_TEACHER_Ğ­Öú¹ÜÀí_MANGER
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('student') and o.name = 'FK_STUDENT_×ÉÑ¯¹ÜÀí_MANGER')
alter table student
   drop constraint FK_STUDENT_×ÉÑ¯¹ÜÀí_MANGER
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('ÊÚ¿Î') and o.name = 'FK_ÊÚ¿Î_ÊÚ¿Î_COURSE')
alter table ÊÚ¿Î
   drop constraint FK_ÊÚ¿Î_ÊÚ¿Î_COURSE
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('ÊÚ¿Î') and o.name = 'FK_ÊÚ¿Î_ÊÚ¿Î2_TEACHER')
alter table ÊÚ¿Î
   drop constraint FK_ÊÚ¿Î_ÊÚ¿Î2_TEACHER
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('Ñ¡¿Î') and o.name = 'FK_Ñ¡¿Î_Ñ¡¿Î_COURSE')
alter table Ñ¡¿Î
   drop constraint FK_Ñ¡¿Î_Ñ¡¿Î_COURSE
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('Ñ¡¿Î') and o.name = 'FK_Ñ¡¿Î_Ñ¡¿Î2_STUDENT')
alter table Ñ¡¿Î
   drop constraint FK_Ñ¡¿Î_Ñ¡¿Î2_STUDENT
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('Teacher')
            and   name  = 'Ğ­Öú¹ÜÀí_FK'
            and   indid > 0
            and   indid < 255)
   drop index Teacher.Ğ­Öú¹ÜÀí_FK
go

if exists (select 1
            from  sysobjects
           where  id = object_id('Teacher')
            and   type = 'U')
   drop table Teacher
go

if exists (select 1
            from  sysobjects
           where  id = object_id('course')
            and   type = 'U')
   drop table course
go

if exists (select 1
            from  sysobjects
           where  id = object_id('manger')
            and   type = 'U')
   drop table manger
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('student')
            and   name  = '×ÉÑ¯¹ÜÀí_FK'
            and   indid > 0
            and   indid < 255)
   drop index student.×ÉÑ¯¹ÜÀí_FK
go

if exists (select 1
            from  sysobjects
           where  id = object_id('student')
            and   type = 'U')
   drop table student
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('ÊÚ¿Î')
            and   name  = 'ÊÚ¿Î_FK'
            and   indid > 0
            and   indid < 255)
   drop index ÊÚ¿Î.ÊÚ¿Î_FK
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('ÊÚ¿Î')
            and   name  = 'ÊÚ¿Î2_FK'
            and   indid > 0
            and   indid < 255)
   drop index ÊÚ¿Î.ÊÚ¿Î2_FK
go

if exists (select 1
            from  sysobjects
           where  id = object_id('ÊÚ¿Î')
            and   type = 'U')
   drop table ÊÚ¿Î
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('Ñ¡¿Î')
            and   name  = 'Ñ¡¿Î_FK'
            and   indid > 0
            and   indid < 255)
   drop index Ñ¡¿Î.Ñ¡¿Î_FK
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('Ñ¡¿Î')
            and   name  = 'Ñ¡¿Î2_FK'
            and   indid > 0
            and   indid < 255)
   drop index Ñ¡¿Î.Ñ¡¿Î2_FK
go

if exists (select 1
            from  sysobjects
           where  id = object_id('Ñ¡¿Î')
            and   type = 'U')
   drop table Ñ¡¿Î
go

/*==============================================================*/
/* Table: Teacher                                               */
/*==============================================================*/
create table Teacher (
   tid                  int                  not null,
   mid                  int                  null,
   tname                int                  not null,
   tsex                 smallint             not null,
   tnation              varchar(20)          not null,
   tnative              varchar(20)          not null,
   constraint PK_TEACHER primary key nonclustered (tid)
)
go

/*==============================================================*/
/* Index: Ğ­Öú¹ÜÀí_FK                                               */
/*==============================================================*/
create index Ğ­Öú¹ÜÀí_FK on Teacher (
mid ASC
)
go

/*==============================================================*/
/* Table: course                                                */
/*==============================================================*/
create table course (
   cid                  int                  not null,
   cname                int                  not null,
   ctime                int                  not null,
   cf                   varchar(20)          not null,
   constraint PK_COURSE primary key nonclustered (cid)
)
go

/*==============================================================*/
/* Table: manger                                                */
/*==============================================================*/
create table manger (
   mid                  int                  not null,
   mnane                varchar(20)          not null,
   constraint PK_MANGER primary key nonclustered (mid)
)
go

/*==============================================================*/
/* Table: student                                               */
/*==============================================================*/
create table student (
   sid                  int                  not null,
   mid                  int                  null,
   sname                int                  not null,
   ssex                 smallint             not null,
   snation              varchar(20)          not null,
   snative              varchar(20)          not null,
   constraint PK_STUDENT primary key nonclustered (sid)
)
go

/*==============================================================*/
/* Index: ×ÉÑ¯¹ÜÀí_FK                                               */
/*==============================================================*/
create index ×ÉÑ¯¹ÜÀí_FK on student (
mid ASC
)
go

/*==============================================================*/
/* Table: ÊÚ¿Î                                                    */
/*==============================================================*/
create table ÊÚ¿Î (
   cid                  int                  not null,
   tid                  int                  not null,
   constraint PK_ÊÚ¿Î primary key nonclustered (cid, tid)
)
go

/*==============================================================*/
/* Index: ÊÚ¿Î2_FK                                                */
/*==============================================================*/
create index ÊÚ¿Î2_FK on ÊÚ¿Î (
tid ASC
)
go

/*==============================================================*/
/* Index: ÊÚ¿Î_FK                                                 */
/*==============================================================*/
create index ÊÚ¿Î_FK on ÊÚ¿Î (
cid ASC
)
go

/*==============================================================*/
/* Table: Ñ¡¿Î                                                    */
/*==============================================================*/
create table Ñ¡¿Î (
   cid                  int                  not null,
   sid                  int                  not null,
   constraint PK_Ñ¡¿Î primary key nonclustered (cid, sid)
)
go

/*==============================================================*/
/* Index: Ñ¡¿Î2_FK                                                */
/*==============================================================*/
create index Ñ¡¿Î2_FK on Ñ¡¿Î (
sid ASC
)
go

/*==============================================================*/
/* Index: Ñ¡¿Î_FK                                                 */
/*==============================================================*/
create index Ñ¡¿Î_FK on Ñ¡¿Î (
cid ASC
)
go

alter table Teacher
   add constraint FK_TEACHER_Ğ­Öú¹ÜÀí_MANGER foreign key (mid)
      references manger (mid)
go

alter table student
   add constraint FK_STUDENT_×ÉÑ¯¹ÜÀí_MANGER foreign key (mid)
      references manger (mid)
go

alter table ÊÚ¿Î
   add constraint FK_ÊÚ¿Î_ÊÚ¿Î_COURSE foreign key (cid)
      references course (cid)
go

alter table ÊÚ¿Î
   add constraint FK_ÊÚ¿Î_ÊÚ¿Î2_TEACHER foreign key (tid)
      references Teacher (tid)
go

alter table Ñ¡¿Î
   add constraint FK_Ñ¡¿Î_Ñ¡¿Î_COURSE foreign key (cid)
      references course (cid)
go

alter table Ñ¡¿Î
   add constraint FK_Ñ¡¿Î_Ñ¡¿Î2_STUDENT foreign key (sid)
      references student (sid)
go

