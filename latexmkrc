add_cus_dep('idx', 'ind', 0, 'makeindex');

sub makeindex {
    my ($base) = @_;
    return system "makeindex -o \"$base.ind\" \"$base.idx\"";
}
