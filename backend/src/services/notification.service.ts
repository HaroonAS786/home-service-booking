import { db, id, now } from "../data/store";
import { Notification, User } from "../models/domain";

export const createNotification = (input: {
  userId: string;
  type?: Notification["type"];
  title: string;
  body: string;
}) => {
  const notification: Notification = {
    id: id(),
    userId: input.userId,
    type: input.type ?? "system",
    title: input.title,
    body: input.body,
    isRead: false,
    createdAt: now()
  };

  db.notifications.set(notification.id, notification);
  return notification;
};

export const listNotifications = (user: User) =>
  [...db.notifications.values()]
    .filter((notification) => notification.userId === user.id || user.role === "admin")
    .sort((a, b) => b.createdAt.localeCompare(a.createdAt));
