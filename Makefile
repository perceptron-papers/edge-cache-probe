verify:
	@PORT=3210 node server.mjs & \
	SERVER_PID=$$!; \
	sleep 1; \
	R1=$$(curl -s localhost:3210/papers/check | grep -o '"render":[0-9]*' | cut -d: -f2); \
	R2=$$(curl -s localhost:3210/papers/check | grep -o '"render":[0-9]*' | cut -d: -f2); \
	kill $$SERVER_PID; \
	if [ -n "$$R1" ] && [ -n "$$R2" ] && [ "$$R2" = "$$((R1 + 1))" ]; then \
		echo "verify: render counter increments per origin hit ($$R1 -> $$R2)"; \
	else \
		echo "verify FAILED: renders '$$R1' '$$R2'"; exit 1; \
	fi
