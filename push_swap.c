/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   push_swap.c                                        :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: nguerrab <nguerrab@student.1337.ma>        +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2026/11/24 15:31:12 by nguerrab          #+#    #+#             */
/*   Updated: 2026/12/02 14:17:22 by nguerrab         ###   ########.fr       */
/*                                                                            */
/* ************************************************************************** */

#include "push_swap.h"

static	void	active_flag(t_ctr *s, t_flag *f)
{
	if (f->sm)
	{
		select_sort(s);
		s->strategy = ft_strdup("Simple / O(n\u00B2)");
	}
	else if (f->md)
	{
		chunk_sort(s);
		s->strategy = ft_strdup("Meduim / O(n\u221An)");
	}
	else
	{
		radix_sort(s);
		s->strategy = ft_strdup("Complex / O(nlog(n))");
	}
	if (f->bn)
		ft_bench(s);
}

static	void	adaptive_flag(t_ctr *s, t_flag *f)
{
	if (s->disorder < 0.2)
	{
		select_sort(s);
		s->strategy = ft_strdup("Adaptive / O(n\u00B2)");
	}
	else if (s->disorder >= 0.2 && s->disorder < 0.5)
	{
		chunk_sort(s);
		s->strategy = ft_strdup("Adaptive / O(n\u221An)");
	}
	else
	{
		radix_sort(s);
		s->strategy = ft_strdup("Adaptive / O(nlog(n))");
	}
	if (f->bn)
		ft_bench(s);
}

void	push_swap(t_ctr *s, t_flag *f, float disorder)
{
	int	t;

	t = f->sm + f->md + f->cp;
	s->disorder = disorder;	
	if (t == 0 || f->ad == 1)
		adaptive_flag(s, f);
	else
		active_flag(s, f);
	free(s->strategy);
}
