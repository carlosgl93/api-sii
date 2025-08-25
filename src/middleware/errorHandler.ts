import { Request, Response, NextFunction } from "express";

interface ErrorWithStatus extends Error {
  status?: number;
  statusCode?: number;
}

export const errorHandler = (err: ErrorWithStatus, req: Request, res: Response, _next: NextFunction): void => {
  // Don't log 404 errors as they're not really errors
  if (err.status !== 404) {
    console.error("Error:", err.message);
    console.error("Stack:", err.stack);
  }

  const status = err.status || err.statusCode || 500;
  const message = err.message || "Internal Server Error";

  res.status(status).json({
    error: {
      message,
      status,
      timestamp: new Date().toISOString(),
      path: req.path
    }
  });
};
