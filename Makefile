.PHONY: help test run build bootstrap promote render-dev render-prod

# ค่าเริ่มต้น (เปลี่ยนให้ตรงกับ GitHub Username ของคุณ)
GITHUB_USER ?= snxxze
IMAGE_NAME  ?= ghcr.io/$(GITHUB_USER)/tofu-k3s-argocd-app

help: ## แสดงรายการคำสั่งทั้งหมด
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-15s\033[0m %s\n", $$1, $$2}'

test: ## รัน Unit Test ของแอป Go
	cd app && go test -v ./...

run: ## รันแอป Go บนเครื่อง Local (Port 8080)
	cd app && go run ./cmd/server

build: ## Build Docker Image บนเครื่อง
	docker build -t $(IMAGE_NAME):local ./app

bootstrap: ## ติดตั้ง Argo CD ผ่าน OpenTofu และเปิดใช้งาน App-of-Apps
	chmod +x scripts/bootstrap.sh
	./scripts/bootstrap.sh

promote: ## โปรโมต Image Tag ล่าสุดจาก Dev ขึ้น Prod
	chmod +x scripts/promote-prod.sh
	./scripts/promote-prod.sh

render-dev: ## พรีวิวไฟล์ YAML สุดท้ายของฝั่ง Dev (Kustomize Build)
	kubectl kustomize deploy/kubernetes/overlays/dev

render-prod: ## พรีวิวไฟล์ YAML สุดท้ายของฝั่ง Prod (Kustomize Build)
	kubectl kustomize deploy/kubernetes/overlays/prod