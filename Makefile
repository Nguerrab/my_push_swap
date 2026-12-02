# **************************************************************************** #
#                                                                              #
#                                                         :::      ::::::::    #
#    Makefile                                           :+:      :+:    :+:    #
#                                                     +:+ +:+         +:+      #
#    By: nguerrab <nguerrab@student.1337.ma>        +#+  +:+       +#+         #
#                                                 +#+#+#+#+#+   +#+            #
#    Created: 2026/10/23 14:00:29 by nguerrab          #+#    #+#              #
#    Updated: 2026/12/02 14:53:14 by nguerrab         ###   ########.fr        #
#                                                                              #
# **************************************************************************** #

NAME = push_swap.a
CC = cc
FLAGS = -Wall -Wextra -Werror

SRC = chunk_sort.c radix_sort_lsd.c select_sort.c ft_manita.c ft_printf.c ft_printf_char.c ft_printf_float.c ft_printf_nbr.c ft_printf_str.c disorder.c push_swap.c bench.c bench_U.c chunk_U.c main_U2.c main_U3.c main_U.c op_stack.c op_stack_r.c small_input_handler.c stack_U2.c stack_U.c
OBJC = $(SRC:%.c=%.o)

.PHONY: clean
all: $(NAME)

clean:
	rm -f $(OBJC)

fclean:	clean
	rm -rf push_swap.a

re: fclean all

$(NAME): $(OBJC)
	ar rcs $(NAME) $(OBJC)
 
%.o: %.c push_swap.h
	$(CC) $(FLAGS) -c $< -o $@

