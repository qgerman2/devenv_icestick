FROM archlinux:multilib-devel-20260322.0.504324

WORKDIR /app

RUN useradd -m user && \
  gpasswd -a user wheel && \
  echo "%wheel ALL=(ALL:ALL) NOPASSWD: ALL" >> /etc/sudoers && \
  chown user:user /app

USER user

# yay
RUN sudo pacman -Sy && sudo pacman -S --needed --noconfirm git base-devel && \
  git clone https://aur.archlinux.org/yay-bin.git && \
  cd yay-bin && \
  makepkg -si --noconfirm

# herramientas
RUN yay -S --noconfirm icestorm-nightly && \
  yay -S --noconfirm nextpnr-ice40-nightly

ENTRYPOINT [ "bash" ]
